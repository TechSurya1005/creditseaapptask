import 'package:creaditsea/app/responsive/screen_type.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class ScreenBreakpoints {
  static const double mobileMax = 767;
  static const double tabletMin = 768;
  static const double tabletMax = 1279;
  static const double desktopMin = 1280;
}

class ResponsiveUtil {
  static ScreenType getScreenType(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final width = size.width;
    return _getScreenTypeFromWidth(width);
  }

  static ScreenType getScreenTypeFromConstraints(BoxConstraints constraints) {
    final width = constraints.maxWidth;
    return _getScreenTypeFromWidth(width);
  }

  static ScreenType _getScreenTypeFromWidth(double width) {
    if (width <= ScreenBreakpoints.mobileMax) {
      return ScreenType.mobile;
    } else if (width >= ScreenBreakpoints.tabletMin &&
        width <= ScreenBreakpoints.tabletMax) {
      return ScreenType.tablet;
    } else {
      return ScreenType.desktop;
    }
  }

  static bool isVerticalLayout(BuildContext context) =>
      MediaQuery.of(context).orientation == Orientation.portrait;

  static bool isHorizontalLayout(BuildContext context) =>
      MediaQuery.of(context).orientation == Orientation.landscape;

  static bool isMobile(BuildContext context) =>
      getScreenType(context) == ScreenType.mobile;

  static bool isTablet(BuildContext context) =>
      getScreenType(context) == ScreenType.tablet;

  static bool isDesktop(BuildContext context) =>
      getScreenType(context) == ScreenType.desktop;

  static bool isWeb(BuildContext context) => kIsWeb;

  static double getHorizontalPadding(BuildContext context) {
    final screenType = getScreenType(context);
    switch (screenType) {
      case ScreenType.mobile:
        return 16.0;
      case ScreenType.tablet:
        return 32.0;
      case ScreenType.desktop:
        return 48.0;
      default:
        return 16.0;
    }
  }

  static int getGridColumns(
      BuildContext context, {
        int mobileColumns = 2,
        int tabletColumns = 3,
        int desktopColumns = 4,
      }) {
    final screenType = getScreenType(context);
    switch (screenType) {
      case ScreenType.mobile:
        return mobileColumns;
      case ScreenType.tablet:
        return tabletColumns;
      case ScreenType.desktop:
        return desktopColumns;
      default:
        return mobileColumns;
    }
  }

  static double getMaxContentWidth(BuildContext context) {
    final screenType = getScreenType(context);
    switch (screenType) {
      case ScreenType.mobile:
        return double.infinity;
      case ScreenType.tablet:
        return 800;
      case ScreenType.desktop:
        return 1200;
      default:
        return double.infinity;
    }
  }

  static double getFontScale(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    if (width <= ScreenBreakpoints.mobileMax) {
      return 1.0;
    } else if (width <= ScreenBreakpoints.tabletMax) {
      return 1.1;
    } else {
      return 1.2;
    }
  }
}

extension ResponsiveContext on BuildContext {
  ScreenType get screenType => ResponsiveUtil.getScreenType(this);

  bool get isMobile => ResponsiveUtil.isMobile(this);

  bool get isTablet => ResponsiveUtil.isTablet(this);

  bool get isDesktop => ResponsiveUtil.isDesktop(this);

  bool get isPortrait => ResponsiveUtil.isVerticalLayout(this);

  bool get isLandscape => ResponsiveUtil.isHorizontalLayout(this);

  double get responsivePadding => ResponsiveUtil.getHorizontalPadding(this);

  double get maxContentWidth => ResponsiveUtil.getMaxContentWidth(this);
}
