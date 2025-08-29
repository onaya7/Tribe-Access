import 'package:flutter/material.dart';
// No need for 'dart:ui' as ui - it's already included with Flutter's material package

class ScannerOverlayPainter extends CustomPainter {
  // Constructor that accepts the animation value
  ScannerOverlayPainter({required this.animationValue});
  // Animation value between 0.0 and 1.0 to control the position of the scanning line
  final double animationValue;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..strokeWidth = 10
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    const cornerLength = 40.0;
    const radius = 50.0;

    // Draw scanning line
    _drawScanningLine(canvas, size);

    // Top-left
    canvas.drawPath(
      Path()
        ..moveTo(0, radius)
        ..quadraticBezierTo(0, 0, radius, 0)
        ..lineTo(cornerLength, 0),
      paint,
    );
    canvas.drawPath(
      Path()
        ..moveTo(0, radius)
        ..lineTo(0, cornerLength),
      paint,
    );

    // Top-right
    canvas.drawPath(
      Path()
        ..moveTo(size.width - cornerLength, 0)
        ..lineTo(size.width - radius, 0)
        ..quadraticBezierTo(size.width, 0, size.width, radius),
      paint,
    );
    canvas.drawPath(
      Path()
        ..moveTo(size.width, radius)
        ..lineTo(size.width, cornerLength),
      paint,
    );

    // Bottom-left
    canvas.drawPath(
      Path()
        ..moveTo(0, size.height - cornerLength)
        ..lineTo(0, size.height - radius)
        ..quadraticBezierTo(0, size.height, radius, size.height),
      paint,
    );
    canvas.drawPath(
      Path()
        ..moveTo(radius, size.height)
        ..lineTo(cornerLength, size.height),
      paint,
    );

    // Bottom-right
    canvas.drawPath(
      Path()
        ..moveTo(size.width - cornerLength, size.height)
        ..lineTo(size.width - radius, size.height)
        ..quadraticBezierTo(size.width, size.height, size.width, size.height - radius),
      paint,
    );
    canvas.drawPath(
      Path()
        ..moveTo(size.width, size.height - radius)
        ..lineTo(size.width, size.height - cornerLength),
      paint,
    );
  }

  // Method to draw the scanning line animation
  void _drawScanningLine(Canvas canvas, Size size) {
    // Create a linear gradient for the scanning line
    final scanLinePaint = Paint()
      ..shader = LinearGradient(
        colors: [
          Colors.white.withValues(alpha: 0),
          Colors.white.withValues(alpha: 0.5),
          Colors.greenAccent.withValues(alpha: 0.8),
          Colors.white.withValues(alpha: 0.5),
          Colors.white.withValues(alpha: 0),
        ],
      ).createShader(Rect.fromLTWH(0, 0, size.width, 5))
      ..style = PaintingStyle.stroke
      ..strokeWidth = 5.0;

    // Calculate the Y position using a sine wave for smooth back-and-forth animation
    // This gives a nice bouncing effect at the top and bottom
    const padding = 20;
    final availableHeight = size.height - (padding * 2);

    // The line's y position is determined by the animation value
    // Using a sine wave creates a smooth up-and-down motion
    final y = padding + availableHeight * animationValue;

    // Draw the scanning line
    canvas.drawLine(Offset(0, y), Offset(size.width, y), scanLinePaint);

    // Add a glow effect around the line
    final glowPaint = Paint()
      ..color = Colors.greenAccent.withValues(alpha: 0.3)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 8.0
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8);

    canvas.drawLine(Offset(0, y), Offset(size.width, y), glowPaint);
  }

  @override
  bool shouldRepaint(covariant ScannerOverlayPainter oldDelegate) {
    // Repaint when the animation value changes
    return oldDelegate.animationValue != animationValue;
  }
}
