import 'package:flutter/material.dart';

class AppColors {
  // === Primary App Colors (Brand / Toolbar / Buttons) ===
  static const Color primary = Color(0xFF0F4C81); // Trust Blue
  static const Color primaryDark = Color(0xFF003C8F);
  static const Color primaryLight = Color(0xFF5E92F3);

  // === Secondary Colors ===
  static const Color secondary = Color(0xFF0F4B92); // Success Green
  static const Color secondaryLight = Color(0xFF2E7DDC);
  static const Color secondaryDark = Color(0xFF166ACC);

  // === Accent Colors (Highlights / CTA) ===
  static const Color accent = Color(0xFF0F4B92); // Emerald
  static const Color accentLight = Color(0xFF135FB8);
  static const Color accentDark = Color(0xFF4A8AD6);

  // === Background Colors ===
  static const Color scaffoldBackground = Color(0xFFF7F9FC);
  static const Color cardBackground = Color(0xFFFFFFFF);
  static const Color darkScaffoldBackground = Color(0xFF121212);
  static const Color darkCardBackground = Color(0xFF1E1E1E);

  // === Text Colors ===
  static const Color text = Color(0xFF1C1C1C);
  static const Color textDark = Color(0xFFFFFFFF);
  static const Color subTitle = Color(0xFF757575);
  static const Color hintColor = Color(0xFF9E9E9E);

  // === Button Colors ===
  static const Color buttonPrimary = Color(0xFF0075FF);
  static const Color buttonSecondary = secondary;
  static const Color buttonText = Colors.white;
  static const Color buttonTextDark = Colors.black;

  // === Border & Shadows ===
  static const Color border = Color(0xFFC8C8C8);
  static const Color shadow = Color(0x1F000000);
  static const Color shadowDark = Color(0x40000000);
  static const Color shadowLight = Color(0x14000000);

  // === App Gradients ===
  static const Gradient ktGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primary, accent],
  );

  static const Gradient ktGradientVertical = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [primaryLight, accentLight],
  );

  static const Gradient profileGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Colors.transparent, primary],
  );

  static const Gradient buttonGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primary, secondary],
  );

  // === Status Colors ===
  static const Color online = Color(0xFF2E7D32);
  static const Color offline = Color(0xFF9E9E9E);
  static const Color premium = Color(0xFFFFC107);

  // === Action Colors ===
  static const Color like = accent;
  static const Color superLike = secondary;
  static const Color nope = Color(0xFFD32F2F);

  // === Social Login Colors ===
  static const Color googleRed = Color(0xFFDB4437);
  static const Color facebookBlue = Color(0xFF1877F2);
  static const Color appleBlack = Color(0xFF000000);

  // === Icons Colors ===
  static const Color iconLightColor = Color(0xFF424242);
  static const Color iconDarkColor = Colors.white;

  // === Process Status Colors ===
  static const Color successColor = Color(0xFF2E7D32);
  static const Color warningColor = Color(0xFFF9A825);
  static const Color errorColor = Color(0xFFD32F2F);
}
