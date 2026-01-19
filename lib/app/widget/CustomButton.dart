import 'package:creaditsea/app/theme/AppColors.dart';
import 'package:creaditsea/app/theme/AppTextStyles.dart';
import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final String title;
  final VoidCallback? onTap;
  final bool isLoading;
  final Color backgroundColor;
  final Color textColor;
  final double height;

  final BorderRadius? borderRadius;

  const CustomButton({
    super.key,
    required this.title,
    required this.onTap,
    this.isLoading = false,
    this.backgroundColor = AppColors.buttonPrimary,
    this.textColor = Colors.white,
    this.height = 48,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: isLoading ? null : onTap,
      child: Container(
        height: height,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isLoading
              ? backgroundColor.withValues(alpha: 0.7)
              : backgroundColor,
          borderRadius: borderRadius ?? BorderRadius.circular(8),
        ),
        child: isLoading
            ? SizedBox(
                height: 22,
                width: 22,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(textColor),
                ),
              )
            : Text(
                title,
                style: AppTextStyle.labelMedium(
                  context,
                ).copyWith(color: textColor, fontWeight: FontWeight.w600),
              ),
      ),
    );
  }
}
