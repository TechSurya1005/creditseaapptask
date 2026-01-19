import 'package:creaditsea/features/loanCalculator/paint/LineThumbShape.dart';
import 'package:creaditsea/features/loanCalculator/paint/SmallRadiusTrackShape.dart';
import 'package:flutter/material.dart';

class LoanAmountSlider extends StatefulWidget {
  final double value;
  final double min;
  final double max;
  final Function(double)? onChanged;
  const LoanAmountSlider({
    super.key,
    required this.value,
    this.onChanged,
    required this.min,
    required this.max,
  });

  @override
  State<LoanAmountSlider> createState() => _LoanAmountSliderState();
}

class _LoanAmountSliderState extends State<LoanAmountSlider> {
  @override
  Widget build(BuildContext context) {
    return SliderTheme(
      data: SliderTheme.of(context).copyWith(
        trackHeight: 16,
        activeTrackColor: const Color(0xFF1677FF),
        inactiveTrackColor: const Color(0xFFE5E7EB), // FIXED
        overlayShape: SliderComponentShape.noOverlay,
        thumbShape: LineThumbShape(),
        trackShape: SmallRadiusTrackShape(radius: 4),
      ),
      child: Slider(
        value: widget.value,
        min: widget.min,
        max: widget.max,
        onChanged: widget.onChanged,
      ),
    );
  }
}
