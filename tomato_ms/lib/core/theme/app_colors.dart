import 'package:material_ui/material_ui.dart';

class AppColors {
  AppColors._();

  // Primary Palette
  static const Color deepForest = Color(0xFF051F20);
  static const Color darkGreen = Color(0xFF0B2B26);
  static const Color forestGreen = Color(0xFF163832);
  static const Color naturalGreen = Color(0xFF235347);

  // Secondary Palette
  static const Color sageGreen = Color(0xFF8EB69B);
  static const Color mintWhite = Color(0xFFDAF1DE);

  // Backgrounds
  static const Color background = deepForest;
  static const Color surface = darkGreen;
  static const Color cardBackground = forestGreen;

  // Text Colors
  static const Color primaryText = mintWhite;
  static const Color secondaryText = Color(0xFFB8CFC0);
  static const Color mutedText = sageGreen;

  // UI Elements
  static const Color primaryButton = mintWhite;
  static const Color primaryButtonText = forestGreen;
  static const Color border = sageGreen;
  static const Color divider = Color(0xFF235347);

  // Gradients
  static const LinearGradient backgroundGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [deepForest, darkGreen, forestGreen],
  );
}
