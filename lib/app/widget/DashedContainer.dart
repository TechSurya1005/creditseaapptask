import 'package:creaditsea/app/theme/AppColors.dart';
import 'package:creaditsea/app/theme/AppSpacing.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';

class DashedContainer extends StatelessWidget {
  final Widget child;
  const DashedContainer({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return DottedBorder(
      animation: AlwaysStoppedAnimation(3.5),
      options: RectDottedBorderOptions(
        color: Colors.grey,
        borderPadding: EdgeInsets.all(AppSpacing.spaceSm),
        strokeWidth: 1,
        padding: EdgeInsets.all(5),
      ),
      child: child,
    );
  }
}
