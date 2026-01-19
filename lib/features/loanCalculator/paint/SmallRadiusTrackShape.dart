import 'package:flutter/material.dart';

class SmallRadiusTrackShape extends RoundedRectSliderTrackShape {
  final double radius;

  const SmallRadiusTrackShape({this.radius = 4});

  @override
  void paint(
    PaintingContext context,
    Offset offset, {
    required RenderBox parentBox,
    required SliderThemeData sliderTheme,
    required Animation<double> enableAnimation,
    required Offset thumbCenter,
    bool isDiscrete = false,
    bool isEnabled = false,
    required TextDirection textDirection,
    double additionalActiveTrackHeight = 0,
    Offset? secondaryOffset,
  }) {
    final trackHeight = sliderTheme.trackHeight ?? 4;

    final trackRect = Rect.fromLTWH(
      offset.dx,
      offset.dy + (parentBox.size.height - trackHeight) / 2,
      parentBox.size.width,
      trackHeight,
    );

    final activePaint = Paint()..color = sliderTheme.activeTrackColor!;
    final inactivePaint = Paint()..color = sliderTheme.inactiveTrackColor!;

    final leftTrack = trackRect.left;
    final rightTrack = thumbCenter.dx;
    final top = trackRect.top;
    final bottom = trackRect.bottom;

    // Active portion
    context.canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTRB(leftTrack, top, rightTrack, bottom),
        Radius.circular(radius),
      ),
      activePaint,
    );

    // Inactive portion
    context.canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTRB(rightTrack, top, trackRect.right, bottom),
        Radius.circular(radius),
      ),
      inactivePaint,
    );
  }

  @override
  Rect getPreferredRect({
    required RenderBox parentBox,
    Offset offset = Offset.zero,
    required SliderThemeData sliderTheme,
    bool isEnabled = false,
    bool isDiscrete = false,
  }) {
    final trackHeight = sliderTheme.trackHeight ?? 4;
    final trackLeft = offset.dx;
    final trackTop = offset.dy + (parentBox.size.height - trackHeight) / 2;
    final trackWidth = parentBox.size.width;

    return Rect.fromLTWH(trackLeft, trackTop, trackWidth, trackHeight);
  }
}
