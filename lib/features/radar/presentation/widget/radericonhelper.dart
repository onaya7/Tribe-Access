import 'dart:async';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:tribe/core/constants/app_color.dart';
import 'package:tribe/utils/logger.dart';

class RadarIconHelper {
  /// Creates a cluster icon with a green background and white border showing the number of clustered events.
  static Future<BitmapDescriptor> createClusterIcon(int count) async {
    const size = 60.0;
    const borderWidth = 2.0;

    final pictureRecorder = ui.PictureRecorder();
    final canvas = Canvas(pictureRecorder);

    // Draw outer white border circle
    final borderPaint = Paint()..color = Colors.white;
    canvas.drawCircle(const Offset(size / 2, size / 2), size / 2, borderPaint);

    // Draw inner green circle (cluster body)
    final backgroundPaint = Paint()..color = AppColor.greenDark11;
    canvas.drawCircle(const Offset(size / 2, size / 2), size / 2 - borderWidth, backgroundPaint);

    // Draw event count text at the center
    final textPainter = TextPainter(
      textDirection: TextDirection.ltr,
      text: TextSpan(
        text: count.toString(),
        style: const TextStyle(fontSize: 20, color: Colors.white, fontWeight: FontWeight.bold),
      ),
    );
    textPainter.layout();
    textPainter.paint(canvas, Offset((size - textPainter.width) / 2, (size - textPainter.height) / 2));

    // Convert the canvas to an image and then to BitmapDescriptor
    final image = await pictureRecorder.endRecording().toImage(size.toInt(), size.toInt());
    final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
    final bytes = byteData!.buffer.asUint8List();

    return BitmapDescriptor.bytes(bytes);
  }

  /// Creates a rounded event marker icon using a network image (event poster/photo).
  static Future<BitmapDescriptor> createEventIcon(String imgUrl) async {
    const size = 60.0;
    const borderWidth = 2.0;

    final pictureRecorder = ui.PictureRecorder();
    final canvas = Canvas(pictureRecorder);

    // Draw outer white border
    final borderPaint = Paint()..color = Colors.white;
    canvas.drawCircle(const Offset(size / 2, size / 2), size / 2, borderPaint);

    // Load network image and prepare to draw it inside a circular clip path
    final stream = NetworkImage(imgUrl).resolve(const ImageConfiguration(size: Size(size, size)));
    final completer = Completer<ui.Image>();
    stream.addListener(
      ImageStreamListener((ImageInfo info, bool _) {
        completer.complete(info.image);
      }),
    );
    final image = await completer.future;

    // Clip and draw the image as a circle inside the border
    final clipPath =
        Path()..addOval(Rect.fromCircle(center: const Offset(size / 2, size / 2), radius: size / 2 - borderWidth));
    canvas.clipPath(clipPath);
    canvas.drawImageRect(
      image,
      Rect.fromLTWH(0, 0, image.width.toDouble(), image.height.toDouble()),
      const Rect.fromLTWH(borderWidth, borderWidth, size - 2 * borderWidth, size - 2 * borderWidth),
      Paint(),
    );

    // Convert to BitmapDescriptor
    final finalImage = await pictureRecorder.endRecording().toImage(size.toInt(), size.toInt());
    final byteData = await finalImage.toByteData(format: ui.ImageByteFormat.png);
    final bytes = byteData!.buffer.asUint8List();

    return BitmapDescriptor.bytes(bytes);
  }

  /// Improved network image loading with better error handling
  static Future<ui.Image> _loadImageFromNetwork(String url) async {
    try {
      final completer = Completer<ui.Image>();
      final imageStream = NetworkImage(url).resolve(ImageConfiguration.empty);

      late ImageStreamListener listener;
      listener = ImageStreamListener(
        (ImageInfo info, bool _) {
          imageStream.removeListener(listener);
          completer.complete(info.image);
        },
        onError: (error, stack) {
          imageStream.removeListener(listener);
          logger.e('Network image load error: $error');
          completer.completeError(error);
        },
      );

      imageStream.addListener(listener);

      // Add timeout
      return completer.future.timeout(
        const Duration(seconds: 10),
        onTimeout: () {
          imageStream.removeListener(listener);
          throw TimeoutException('Image load timeout', const Duration(seconds: 10));
        },
      );
    } catch (e) {
      logger.e('Error loading image from network: $e');
      // Load a default image instead
      final bytes = await rootBundle.load('assets/images/default_marker.png');
      final codec = await ui.instantiateImageCodec(bytes.buffer.asUint8List());
      final frame = await codec.getNextFrame();
      return frame.image;
    }
  }

  static Future<BitmapDescriptor> createMaskedMarker({
    required String maskAssetPath,
    required String imageUrl,
    Size size = const Size(150, 150),
  }) async {
    // Load the mask (from asset)
    final maskData = await rootBundle.load(maskAssetPath);
    final maskBytes = maskData.buffer.asUint8List();
    final maskCodec = await ui.instantiateImageCodec(
      maskBytes,
      targetWidth: size.width.toInt(),
      targetHeight: size.height.toInt(),
    );
    final maskFrame = await maskCodec.getNextFrame();
    final maskImage = maskFrame.image;

    // Load the fill image (from network)
    // final imageResponse = await http.get(Uri.parse(imageUrl));
    // final Uint8List imageBytes = imageResponse.bodyBytes;
    // final imageCodec = await ui.instantiateImageCodec(
    //   imageBytes,
    //   targetWidth: size.width.toInt(),
    //   targetHeight: size.height.toInt(),
    // );
    final imgNwk = await _loadImageFromNetwork(imageUrl);
    final imageBytes = await imgNwk.toByteData(format: ui.ImageByteFormat.png);
    final imageCodec = await ui.instantiateImageCodec(
      imageBytes!.buffer.asUint8List(),
      targetWidth: size.width.toInt(),
      targetHeight: size.height.toInt(),
    );
    final imageFrame = await imageCodec.getNextFrame();
    final fillImage = imageFrame.image;

    // Blend using Canvas + srcIn mode
    final recorder = ui.PictureRecorder();
    final canvas = Canvas(recorder);

    // Apply transparency to the fill image using a layer
    final transparentPaint = Paint()..color = const Color.fromRGBO(255, 255, 255, 0.4);

    canvas.saveLayer(Rect.fromLTWH(0, 0, size.width, size.height), transparentPaint);

    // Draw the fill image first
    paintImage(canvas: canvas, rect: Rect.fromLTWH(0, 0, size.width, size.height), image: fillImage, fit: BoxFit.cover);

    canvas.restore();
    // Apply mask with dstIn
    final maskPaint = Paint()..blendMode = BlendMode.dstIn;

    canvas.drawImageRect(
      maskImage,
      Rect.fromLTWH(0, 0, maskImage.width.toDouble(), maskImage.height.toDouble()),
      Rect.fromLTWH(0, 0, size.width, size.height),
      maskPaint,
    );

    final finalImage = await recorder.endRecording().toImage(size.width.toInt(), size.height.toInt());
    final pngBytes = await finalImage.toByteData(format: ui.ImageByteFormat.png);

    return BitmapDescriptor.bytes(pngBytes!.buffer.asUint8List());
  }
}
