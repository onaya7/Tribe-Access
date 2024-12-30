import 'dart:async';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:tribe/core/constants/app_color.dart';

class RadarIconHelper {
  /// Creates a cluster icon with a count, a green background, and a white border.
  static Future<BitmapDescriptor> createClusterIcon(int count) async {
    const size = 60.0;
    const borderWidth = 2.0;

    final pictureRecorder = ui.PictureRecorder();
    final canvas = Canvas(pictureRecorder);

    // Draw the white border
    final borderPaint = Paint()..color = Colors.white;
    canvas.drawCircle(const Offset(size / 2, size / 2), size / 2, borderPaint);

    // Draw green circle background inside the border
    final backgroundPaint = Paint()..color = AppColor.greenDark11;
    canvas.drawCircle(const Offset(size / 2, size / 2), size / 2 - borderWidth, backgroundPaint);

    // Add event count text
    final textPainter = TextPainter(
      textDirection: TextDirection.ltr,
      text: TextSpan(
        text: count.toString(),
        style: const TextStyle(
          fontSize: 20,
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
    textPainter.layout();
    textPainter.paint(
      canvas,
      Offset((size - textPainter.width) / 2, (size - textPainter.height) / 2),
    );

    // Convert canvas to BitmapDescriptor
    final image = await pictureRecorder.endRecording().toImage(size.toInt(), size.toInt());
    final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
    final bytes = byteData!.buffer.asUint8List();

    return BitmapDescriptor.bytes(bytes);
  }

  /// Creates an event icon with a rounded image and a white border.
  static Future<BitmapDescriptor> createEventIcon(String imgUrl) async {
    const size = 60.0;
    const borderWidth = 2.0;

    final pictureRecorder = ui.PictureRecorder();
    final canvas = Canvas(pictureRecorder);

    // Draw white border
    final borderPaint = Paint()..color = Colors.white;
    canvas.drawCircle(const Offset(size / 2, size / 2), size / 2, borderPaint);

    // Load and draw the event image inside the border
    final stream = NetworkImage(imgUrl).resolve(
      const ImageConfiguration(size: Size(size, size)),
    );

    final completer = Completer<ui.Image>();
    stream.addListener(
      ImageStreamListener((ImageInfo info, bool _) {
        completer.complete(info.image);
      }),
    );

    final image = await completer.future;

    // Clip the image to a rounded circle
    final clipPath = Path()
      ..addOval(Rect.fromCircle(center: const Offset(size / 2, size / 2), radius: size / 2 - borderWidth));

    canvas.clipPath(clipPath);
    canvas.drawImageRect(
      image,
      Rect.fromLTWH(0, 0, image.width.toDouble(), image.height.toDouble()),
      const Rect.fromLTWH(borderWidth, borderWidth, size - 2 * borderWidth, size - 2 * borderWidth),
      Paint(),
    );

    // Convert canvas to BitmapDescriptor
    final finalImage = await pictureRecorder.endRecording().toImage(size.toInt(), size.toInt());
    final byteData = await finalImage.toByteData(format: ui.ImageByteFormat.png);
    final bytes = byteData!.buffer.asUint8List();

    return BitmapDescriptor.bytes(bytes);
  }
}
