import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:tribe/core/constants/app_color.dart';

class RadarImageWrapper extends StatelessWidget {
  const RadarImageWrapper({
    required this.imageUrl,
    super.key,
    this.width = 40,
    this.height = 40,
    this.backgroundColor = Colors.transparent,
    this.iconColor = Colors.white,
    this.iconSize = 36,
    this.isLoading = false,
  });

  final String imageUrl;
  final double width;
  final double height;
  final bool isLoading;
  final Color backgroundColor;
  final Color iconColor;
  final double iconSize;

  @override
  Widget build(BuildContext context) {
    return CachedNetworkImage(
      imageUrl: imageUrl,
      imageBuilder: (context, imageProvider) => Container(
          width: width,
          height: height,
          decoration: BoxDecoration(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(10),
              bottomLeft: Radius.circular(10),
            ),
            image: DecorationImage(
              image: imageProvider,
              fit: BoxFit.cover,
            ),
          )),
      placeholder: (context, url) => Shimmer.fromColors(
        baseColor: Colors.black45,
        highlightColor: Colors.black12,
        child: Container(
          width: width,
          height: height,
          decoration: BoxDecoration(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(10),
              bottomLeft: Radius.circular(10),
            ),
            color: backgroundColor,
          ),
        ),
      ),
      errorWidget: (context, url, error) => Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(10),
            bottomLeft: Radius.circular(10),
          ),
          color: AppColor.gray10,
        ),
      ),
    );
  }
}
