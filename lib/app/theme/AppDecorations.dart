import 'package:creaditsea/app/theme/AppColors.dart';
import 'package:creaditsea/app/theme/AppSizes.dart';
import 'package:flutter/material.dart';

class AppDecorations {
  static BoxDecoration topRoundedContainer({
    Color? color,
    double radius = AppSizes.cardRadiusMd,
    List<BoxShadow>? boxShadow,
  }) {
    return BoxDecoration(
      color: color ?? Colors.grey.shade50,
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(radius),
        topRight: Radius.circular(radius),
      ),
      boxShadow: boxShadow ?? null,
    );
  }

  static BoxDecoration allRoundedContainer({
    Color? color,
    double radius = AppSizes.cardElevationSm,
  }) {
    return BoxDecoration(
      color: color ?? AppColors.cardBackground,
      borderRadius: BorderRadius.circular(radius),
    );
  }

  static BoxDecoration commonCardDecoration({
    double borderRadius = AppSizes.cardRadiusMd,
    Color backgroundColor = AppColors.cardBackground,
    Color borderColor = AppColors.border,
    double borderWidth = 1.0,
  }) {
    return BoxDecoration(
      borderRadius: BorderRadius.circular(borderRadius),
      border: Border.all(color: borderColor, width: borderWidth),
      color: backgroundColor,
    );
  }
}
