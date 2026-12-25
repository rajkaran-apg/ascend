import 'dart:io';

/// Read-only audit of app/mobile/ Android & iOS project configuration against Step 11 requirements.
/// Does NOT modify any file inside app/mobile/.
void main() {
  final root = Directory(r'V:\Obsidien\Vaults\agy\agy\Project\local projects\ASCEND App\app\mobile');
  print('=== ASCEND Step 11: Platform Configuration Audit (Read-Only) ===');

  final checks = <String, String>{
    'pubspec.yaml': '${root.path}\\pubspec.yaml',
    'android/app/build.gradle.kts': '${root.path}\\android\\app\\build.gradle.kts',
    'android/app/src/main/AndroidManifest.xml': '${root.path}\\android\\app\\src\\main\\AndroidManifest.xml',
    'ios/Runner.xcodeproj/project.pbxproj': '${root.path}\\ios\\Runner.xcodeproj\\project.pbxproj',
    'ios/Runner/Info.plist': '${root.path}\\ios\\Runner\\Info.plist',
    'ios/Runner/PrivacyInfo.xcprivacy': '${root.path}\\ios\\Runner\\PrivacyInfo.xcprivacy',
  };

  for (final entry in checks.entries) {
    final f = File(entry.value);
    print('${f.existsSync() ? '[FOUND]' : '[MISSING]'} ${entry.key}');
  }

  final pubspec = File('${root.path}\\pubspec.yaml').readAsStringSync();
  final hasProtoLeak = ['drift', 'sqlite3', 'cryptography', 'google_mlkit', 'home_widget', 'flutter_local_notifications', 'pdfrx', 'file_picker']
      .where((pkg) => pubspec.contains('$pkg:'))
      .toList();
  print('Prototype deps leaked into app/mobile/pubspec.yaml: ${hasProtoLeak.isEmpty ? "NONE (Clean)" : hasProtoLeak}');

  final manifestFile = File('${root.path}\\android\\app\\src\\main\\AndroidManifest.xml');
  if (manifestFile.existsSync()) {
    final manifest = manifestFile.readAsStringSync();
    final perms = RegExp(r'android:name="([^"]*permission[^"]*)"').allMatches(manifest).map((m) => m.group(1)!).toList();
    print('Main AndroidManifest explicit permissions: ${perms.isEmpty ? "NONE" : perms}');
  }

  final gradleFile = File('${root.path}\\android\\app\\build.gradle.kts');
  if (gradleFile.existsSync()) {
    final g = gradleFile.readAsStringSync();
    for (final line in g.split('\n')) {
      final t = line.trim();
      if (t.startsWith('minSdk') || t.startsWith('targetSdk') || t.startsWith('compileSdk') || t.startsWith('applicationId') || t.startsWith('namespace')) {
        print('Gradle: $t');
      }
    }
  }

  final pbxFile = File('${root.path}\\ios\\Runner.xcodeproj\\project.pbxproj');
  if (pbxFile.existsSync()) {
    final pbx = pbxFile.readAsStringSync();
    final deployTargets = RegExp(r'IPHONEOS_DEPLOYMENT_TARGET = ([^;]+);').allMatches(pbx).map((m) => m.group(1)!).toSet();
    final bundleIds = RegExp(r'PRODUCT_BUNDLE_IDENTIFIER = ([^;]+);').allMatches(pbx).map((m) => m.group(1)!).toSet();
    print('iOS IPHONEOS_DEPLOYMENT_TARGET: $deployTargets');
    print('iOS PRODUCT_BUNDLE_IDENTIFIER: $bundleIds');
  }
}
