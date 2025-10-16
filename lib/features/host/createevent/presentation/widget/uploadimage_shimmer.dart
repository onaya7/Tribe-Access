import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class UploadimageShimmer extends StatelessWidget {
  const UploadimageShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.white24,
      highlightColor: Colors.white12,
      child: Container(
        padding: const EdgeInsets.all(20),
        height: 328,
        width: 230,
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(10), color: Colors.white),
        child: Container(width: double.infinity, height: 20, color: Colors.white),
      ),
    );
  }
}
