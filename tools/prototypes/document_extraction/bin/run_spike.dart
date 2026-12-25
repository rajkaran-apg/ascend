import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:archive/archive.dart';
import 'package:csv/csv.dart';
import 'package:excel/excel.dart';
import 'package:path/path.dart' as p;
import 'package:xml/xml.dart';

enum Flag { missingRequired, unknownUnit, ambiguousValue, duplicateEntry, badFileSignature, zipBombGuard }

class ExtractedItem {
  ExtractedItem({
    required this.kind,
    required this.title,
    this.sets,
    this.reps,
    this.calories,
    this.proteinG,
    this.quantityText,
    List<Flag>? flags,
  }) : flags = flags ?? [];

  final String kind; // workout | meal | hydration
  final String title;
  final int? sets;
  final String? reps;
  final int? calories;
  final double? proteinG;
  final String? quantityText;
  final List<Flag> flags;

  bool get needsReview => flags.isNotEmpty;
}

bool isZipMagic(Uint8List bytes) =>
    bytes.length >= 4 && bytes[0] == 0x50 && bytes[1] == 0x4B && bytes[2] == 0x03 && bytes[3] == 0x04;

bool isPdfMagic(Uint8List bytes) =>
    bytes.length >= 4 && bytes[0] == 0x25 && bytes[1] == 0x50 && bytes[2] == 0x44 && bytes[3] == 0x46; // %PDF

/// Guards against zip-bomb attacks in DOCX / XLSX containers (untrusted inputs!).
bool checkZipSafety(Uint8List bytes, {int maxUncompressedBytes = 25 * 1024 * 1024, double maxRatio = 25.0}) {
  if (!isZipMagic(bytes)) return false;
  final archive = ZipDecoder().decodeBytes(bytes);
  var total = 0;
  for (final f in archive) {
    if (!f.isFile) continue;
    total += f.size;
    if (total > maxUncompressedBytes) return false;
  }
  final ratio = bytes.isEmpty ? 999.0 : total / bytes.length;
  return ratio <= maxRatio;
}

List<ExtractedItem> parseTxtLines(String content) {
  final items = <ExtractedItem>[];
  final seen = <String>{};
  final workoutRe = RegExp(r'^-\s*([^:]+):\s*(\d+)\s*x\s*([0-9\-]+)\s*$', caseSensitive: false);
  final hydrationRe = RegExp(r'water|hydration', caseSensitive: false);

  for (final raw in const LineSplitter().convert(content)) {
    final line = raw.trim();
    if (line.isEmpty || line.startsWith('#')) continue;
    final wMatch = workoutRe.firstMatch(line);
    if (wMatch != null) {
      final name = wMatch.group(1)!.trim();
      final flags = <Flag>[];
      if (!seen.add('w:${name.toLowerCase()}')) flags.add(Flag.duplicateEntry);
      items.add(ExtractedItem(
        kind: 'workout',
        title: name,
        sets: int.parse(wMatch.group(2)!),
        reps: wMatch.group(3)!,
        flags: flags,
      ));
    } else if (hydrationRe.hasMatch(line)) {
      final numMatch = RegExp(r'(\d+(\.\d+)?)\s*(L|ml)?', caseSensitive: false).firstMatch(line);
      final flags = <Flag>[];
      if (numMatch?.group(3) == null) flags.add(Flag.unknownUnit);
      items.add(ExtractedItem(kind: 'hydration', title: line, quantityText: numMatch?.group(0), flags: flags));
    } else if (line.startsWith('-')) {
      // Unstructured item — NEVER silently invent macros or sets!
      items.add(ExtractedItem(
        kind: 'meal',
        title: line.substring(1).trim(),
        calories: null,
        proteinG: null,
        flags: [Flag.missingRequired, Flag.ambiguousValue],
      ));
    }
  }
  return items;
}

List<ExtractedItem> parseCsvMeals(String content) {
  final rows = const CsvToListConverter(eol: '\n').convert(content);
  if (rows.isEmpty) return [];
  final items = <ExtractedItem>[];
  for (var i = 1; i < rows.length; i++) {
    final row = rows[i];
    if (row.isEmpty) continue;
    final title = row[0].toString().trim();
    final qty = row.length > 1 ? row[1].toString().trim() : '';
    final calRaw = row.length > 2 ? row[2].toString().trim() : '';
    final proRaw = row.length > 3 ? row[3].toString().trim() : '';
    final cal = int.tryParse(calRaw);
    final pro = double.tryParse(proRaw);
    final flags = <Flag>[];
    if (cal == null || pro == null) flags.add(Flag.missingRequired); // preserve NULL, never guess 0!
    if (qty.isEmpty || !RegExp(r'(g|ml|katori|roti|scoop|piece)', caseSensitive: false).hasMatch(qty)) {
      flags.add(Flag.unknownUnit);
    }
    items.add(ExtractedItem(kind: 'meal', title: title, quantityText: qty, calories: cal, proteinG: pro, flags: flags));
  }
  return items;
}

String extractDocxText(Uint8List docxBytes) {
  final archive = ZipDecoder().decodeBytes(docxBytes);
  final docXml = archive.findFile('word/document.xml');
  if (docXml == null) {
    throw const FormatException('Missing word/document.xml inside DOCX archive.');
  }
  final xmlStr = utf8.decode(docXml.content as List<int>);
  final doc = XmlDocument.parse(xmlStr);
  final paragraphs = <String>[];
  for (final pNode in doc.findAllElements('w:p')) {
    final text = pNode.findAllElements('w:t').map((t) => t.innerText).join();
    if (text.trim().isNotEmpty) paragraphs.add(text.trim());
  }
  return paragraphs.join('\n');
}

Uint8List buildSyntheticDocx(List<String> lines) {
  final buf = StringBuffer()
    ..writeln('<?xml version="1.0" encoding="UTF-8" standalone="yes"?>')
    ..writeln('<w:document xmlns:w="http://schemas.openxmlformats.org/wordprocessingml/2006/main"><w:body>');
  for (final line in lines) {
    final escaped = line.replaceAll('&', '&amp;').replaceAll('<', '&lt;').replaceAll('>', '&gt;');
    buf.writeln('<w:p><w:r><w:t>$escaped</w:t></w:r></w:p>');
  }
  buf.writeln('</w:body></w:document>');
  final xmlBytes = utf8.encode(buf.toString());
  final archive = Archive()..addFile(ArchiveFile('word/document.xml', xmlBytes.length, xmlBytes));
  return Uint8List.fromList(ZipEncoder().encode(archive)!);
}

Uint8List buildSyntheticXlsx() {
  final excel = Excel.createExcel();
  final sheet = excel['Sheet1'];
  sheet.appendRow([TextCellValue('Exercise'), TextCellValue('Sets'), TextCellValue('Reps')]);
  sheet.appendRow([TextCellValue('Barbell Squat'), IntCellValue(4), TextCellValue('8-10')]);
  sheet.appendRow([TextCellValue('Romanian Deadlift'), IntCellValue(3), TextCellValue('10')]);
  sheet.appendRow([TextCellValue('Walking Lunges'), TextCellValue('?'), TextCellValue('12/leg')]);
  return Uint8List.fromList(excel.encode()!);
}

void main() {
  final tmpDir = Directory(p.join(Directory.current.path, '.proto_tmp'));
  if (tmpDir.existsSync()) tmpDir.deleteSync(recursive: true);
  tmpDir.createSync(recursive: true);

  print('=== ASCEND Step 11: Local Document Extraction Prototype (Zero Cloud) ===');

  // 1. TXT extraction
  const sampleTxt = '''
# Monday Upper Body (Synthetic Plan)
- Bench Press: 4 x 8-10
- Pull Ups: 3 x 8
- Bench Press: 4 x 8-10
- Oats with milk and banana (macros TBD)
- Daily water target: 3000 ml
- Extra hydration: 2
''';
  final txtFile = File(p.join(tmpDir.path, 'plan.txt'))..writeAsStringSync(sampleTxt);
  final txtSw = Stopwatch()..start();
  final txtItems = parseTxtLines(txtFile.readAsStringSync());
  txtSw.stop();
  print('1. TXT (${txtFile.lengthSync()} B): ${txtItems.length} items in ${txtSw.elapsedMicroseconds} us | flaggedForReview=${txtItems.where((i) => i.needsReview).length}');
  for (final i in txtItems) {
    print('   [${i.kind}] "${i.title}" sets=${i.sets} reps=${i.reps} kcal=${i.calories} flags=${i.flags.map((f) => f.name).toList()}');
  }

  // 2. CSV extraction
  const sampleCsv = 'Meal,Quantity,Calories,ProteinG\n'
      'Paneer Bhurji,150g,360,24.5\n'
      'Dal Tadka,1 katori,,\n'
      'Evening Shake,some scoop,220,25\n';
  final csvFile = File(p.join(tmpDir.path, 'meals.csv'))..writeAsStringSync(sampleCsv);
  final csvSw = Stopwatch()..start();
  final csvItems = parseCsvMeals(csvFile.readAsStringSync());
  csvSw.stop();
  print('2. CSV (${csvFile.lengthSync()} B): ${csvItems.length} items in ${csvSw.elapsedMicroseconds} us | flaggedForReview=${csvItems.where((i) => i.needsReview).length}');
  for (final i in csvItems) {
    print('   [${i.kind}] "${i.title}" qty="${i.quantityText}" kcal=${i.calories} pro=${i.proteinG} flags=${i.flags.map((f) => f.name).toList()}');
  }

  // 3. XLSX extraction
  final xlsxBytes = buildSyntheticXlsx();
  final xlsxFile = File(p.join(tmpDir.path, 'workouts.xlsx'))..writeAsBytesSync(xlsxBytes);
  final xlsxSw = Stopwatch()..start();
  final xlsxSafe = checkZipSafety(xlsxBytes);
  final decodedExcel = Excel.decodeBytes(xlsxBytes);
  final xlsxRows = decodedExcel.tables['Sheet1']?.rows ?? [];
  xlsxSw.stop();
  var xlsxFlagged = 0;
  for (var r = 1; r < xlsxRows.length; r++) {
    final setsStr = xlsxRows[r][1]?.value?.toString() ?? '';
    if (int.tryParse(setsStr) == null) xlsxFlagged++;
  }
  print('3. XLSX (${xlsxFile.lengthSync()} B): zipSafe=$xlsxSafe | dataRows=${xlsxRows.length - 1} | flaggedAmbiguousSets=$xlsxFlagged | time=${xlsxSw.elapsedMilliseconds} ms');

  // 4. DOCX extraction (pure Dart archive + XML)
  final docxBytes = buildSyntheticDocx([
    '# Tuesday Pull Day (Synthetic DOCX)',
    '- Barbell Row: 4 x 8',
    '- Face Pulls: 3 x 15',
    '- Post-workout curd bowl',
  ]);
  final docxFile = File(p.join(tmpDir.path, 'coach_plan.docx'))..writeAsBytesSync(docxBytes);
  final docxSw = Stopwatch()..start();
  final docxSafe = checkZipSafety(docxBytes);
  final docxText = extractDocxText(docxBytes);
  final docxItems = parseTxtLines(docxText);
  docxSw.stop();
  print('4. DOCX (${docxFile.lengthSync()} B): zipSafe=$docxSafe | items=${docxItems.length} | flaggedForReview=${docxItems.where((i) => i.needsReview).length} | time=${docxSw.elapsedMilliseconds} ms');

  // 5. Magic-byte rejection test (plain text disguised as .docx)
  final fakeDocxBytes = Uint8List.fromList(utf8.encode('NOT_A_REAL_DOCX_EXECUTABLE_OR_TEXT'));
  final fakeDocxAccepted = checkZipSafety(fakeDocxBytes);
  print('5. Spoofed fake .docx rejected by magic bytes: ${!fakeDocxAccepted}');

  // 6. Fake .pdf header vs real %PDF header check
  final fakePdfAccepted = isPdfMagic(fakeDocxBytes);
  final realPdfHeaderCheck = isPdfMagic(Uint8List.fromList(utf8.encode('%PDF-1.7\n')));
  print('6. PDF magic check: spoofed rejected=${!fakePdfAccepted} | valid %PDF detected=$realPdfHeaderCheck');

  print('Note: PDF full text extraction (pdfrx/PDFium) and JPG/PNG OCR (ML Kit bundled Latin+Devanagari) are evaluated separately in README.md due to native binary/SDK requirements.');
  tmpDir.deleteSync(recursive: true);
  print('Prototype complete.');
}
