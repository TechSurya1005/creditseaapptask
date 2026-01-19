import 'package:creaditsea/app/extensions/themeExtension.dart';
import 'package:creaditsea/app/responsive/ResponsiveUtil.dart';
import 'package:creaditsea/app/responsive/screen_type.dart' show ScreenType;
import 'package:creaditsea/app/theme/AppColors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppTextStyle {
  static Color _textColor(BuildContext context) =>
      context.isDarkTheme ? AppColors.textDark : AppColors.text;

  static double responsiveFontSize(
    BuildContext context, {
    required double mobile,
    required double tablet,
    required double desktop,
  }) {
    final screenType = ResponsiveUtil.getScreenType(context);
    switch (screenType) {
      case ScreenType.mobile:
        return mobile.sp;
      case ScreenType.tablet:
        return tablet.sp;
      case ScreenType.desktop:
        return desktop.sp;
      default:
        return mobile.sp;
    }
  }

  static double _scale(BuildContext context) =>
      ResponsiveUtil.getFontScale(context);

  static TextStyle _base(
    BuildContext context, {
    required double size,
    FontWeight weight = FontWeight.w400,
    double letterSpacing = 0,
    double height = 1.3,
  }) {
    return TextStyle(
      fontFamily: 'Poppins',
      color: _textColor(context),
      fontSize: size * _scale(context),
      fontWeight: weight,
      letterSpacing: letterSpacing,
      height: height,
    );
  }

  // Display
  static TextStyle displayLarge(BuildContext context) => _base(
    context,
    size: responsiveFontSize(context, mobile: 96, tablet: 112, desktop: 128),
    weight: FontWeight.w300,
    letterSpacing: -1.5,
  );

  static TextStyle displayMedium(BuildContext context) => _base(
    context,
    size: responsiveFontSize(context, mobile: 60, tablet: 72, desktop: 84),
    weight: FontWeight.w300,
    letterSpacing: -0.5,
  );

  static TextStyle displaySmall(BuildContext context) => _base(
    context,
    size: responsiveFontSize(context, mobile: 48, tablet: 56, desktop: 64),
  );

  // Headlines
  static TextStyle headlineMedium(BuildContext context) => _base(
    context,
    size: responsiveFontSize(context, mobile: 34, tablet: 40, desktop: 48),
    weight: FontWeight.w600,
  );

  static TextStyle headlineSmall(BuildContext context) => _base(
    context,
    size: responsiveFontSize(context, mobile: 24, tablet: 28, desktop: 32),
    weight: FontWeight.w600,
  );

  // Titles
  static TextStyle titleLarge(BuildContext context) => _base(
    context,
    size: responsiveFontSize(context, mobile: 20, tablet: 22, desktop: 24),
    weight: FontWeight.w500,
  );

  static TextStyle titleMedium(BuildContext context) => _base(
    context,
    size: responsiveFontSize(context, mobile: 16, tablet: 18, desktop: 20),
  );

  static TextStyle titleSmall(BuildContext context) => _base(
    context,
    size: responsiveFontSize(context, mobile: 14, tablet: 15, desktop: 16),
    weight: FontWeight.w500,
  );

  // Body
  static TextStyle bodyLarge(BuildContext context) => _base(
    context,
    size: responsiveFontSize(context, mobile: 16, tablet: 17, desktop: 18),
  );

  static TextStyle bodyMedium(BuildContext context) => _base(
    context,
    size: responsiveFontSize(context, mobile: 14, tablet: 15, desktop: 16),
  );

  static TextStyle bodySmall(BuildContext context) => _base(
    context,
    size: responsiveFontSize(context, mobile: 12, tablet: 13, desktop: 14),
  );

  // Labels & Buttons
  static TextStyle labelLarge(BuildContext context) => _base(
    context,
    size: responsiveFontSize(context, mobile: 16, tablet: 18, desktop: 20),
    weight: FontWeight.w600,
  );

  static TextStyle labelMedium(BuildContext context) => _base(
    context,
    size: responsiveFontSize(context, mobile: 14, tablet: 16, desktop: 18),
    weight: FontWeight.w500,
  );

  static TextStyle labelSmall(BuildContext context) => _base(
    context,
    size: responsiveFontSize(context, mobile: 12, tablet: 11, desktop: 12),
    weight: FontWeight.w500,
  );

  static TextStyle button(BuildContext context) => _base(
    context,
    size: responsiveFontSize(context, mobile: 16, tablet: 17, desktop: 18),
    weight: FontWeight.w600,
  );

  static TextStyle caption(BuildContext context) => _base(
    context,
    size: responsiveFontSize(context, mobile: 11, tablet: 12, desktop: 13),
  );

  static TextStyle overline(BuildContext context) => _base(
    context,
    size: responsiveFontSize(context, mobile: 9, tablet: 10, desktop: 11),
    weight: FontWeight.w500,
  );

  static TextStyle custom(
    BuildContext context, {
    required double mobile,
    required double tablet,
    required double desktop,
    FontWeight weight = FontWeight.w400,
    double height = 1.3,
    double letterSpacing = 0,
  }) {
    return _base(
      context,
      size: responsiveFontSize(
        context,
        mobile: mobile,
        tablet: tablet,
        desktop: desktop,
      ),
      weight: weight,
      height: height,
      letterSpacing: letterSpacing,
    );
  }
}
