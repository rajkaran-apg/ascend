import 'package:ascend_app/app/theme/app_colors.dart';
import 'package:ascend_app/app/theme/app_theme.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  group('AppTheme', () {
    test('light theme configures expected brightness and palette', () {
      final theme = AppTheme.light;
      expect(theme.brightness, Brightness.light);
      expect(theme.useMaterial3, isTrue);
      expect(theme.colorScheme.primary, AppColors.electricBlue);
      expect(theme.colorScheme.secondary, AppColors.violetAccent);
      expect(theme.scaffoldBackgroundColor, AppColors.lightBackground);
    });

    test('dark theme configures expected brightness and palette', () {
      final theme = AppTheme.dark;
      expect(theme.brightness, Brightness.dark);
      expect(theme.useMaterial3, isTrue);
      expect(theme.colorScheme.primary, AppColors.electricBlueLight);
      expect(theme.colorScheme.secondary, AppColors.violetAccentLight);
      expect(theme.scaffoldBackgroundColor, AppColors.darkBackground);
    });
  });
}
