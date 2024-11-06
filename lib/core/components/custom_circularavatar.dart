import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:shimmer/shimmer.dart';
import 'package:tribe/core/constants/app_color.dart';

class CustomCircularAvatar extends StatelessWidget {
  const CustomCircularAvatar({
    required this.imageUrl,
    super.key,
    this.radius = 40,
    this.backgroundColor = Colors.transparent,
    this.iconColor = Colors.white,
    this.iconSize = 36,
    this.isLoading = false,
  });

  final String imageUrl;
  final double radius;
  final bool isLoading;
  final Color backgroundColor;
  final Color iconColor;
  final double iconSize;

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 300),
      transitionBuilder: (child, animation) => ScaleTransition(
        scale: animation,
        child: child,
      ),
      child: !isLoading
          ? Container(
              width: radius * 2,
              height: radius * 2,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.1),
                    spreadRadius: 5,
                    blurRadius: 7,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: CachedNetworkImage(
                imageUrl: imageUrl,
                imageBuilder: (context, imageProvider) => CircleAvatar(
                  radius: radius,
                  backgroundImage: imageProvider,
                ),
                placeholder: (context, url) => Shimmer.fromColors(
                  baseColor: Colors.grey.shade300,
                  highlightColor: Colors.grey.shade100,
                  child: CircleAvatar(
                    radius: radius,
                    backgroundColor: backgroundColor,
                  ),
                ),
                errorWidget: (context, url, error) => Container(
                  width: radius * 2,
                  height: radius * 2,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: Theme.of(context).brightness == Brightness.dark
                          ? Colors.white
                          : AppColor.black,
                      width: 1.5,
                    ),
                  ),
                  child: CircleAvatar(
                    radius: radius,
                    backgroundColor: backgroundColor,
                    child: Icon(
                      Icons.insert_photo_outlined,
                      color: Theme.of(context).brightness == Brightness.dark
                          ? Colors.white
                          : AppColor.black,
                      size: iconSize,
                    ),
                  ),
                ),
              ),
            )
          : CircleAvatar(
              radius: radius,
              backgroundColor: backgroundColor,
              child: SpinKitFadingCircle(
                color: Theme.of(context).brightness == Brightness.dark
                    ? Colors.white
                    : AppColor.black,
                size: iconSize,
              ),
            ),
    );
  }
}
