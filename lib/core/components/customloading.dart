import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:tribe/core/constants/app_color.dart';
import 'package:tribe/core/constants/app_size.dart';

class CustomLoading extends StatelessWidget {
  const CustomLoading({
    super.key,
    this.title,
    this.subtitile = 'This will only take few seconds',
  });
  final String? title;
  final String? subtitile;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.8,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: SizedBox(
              width: 70,
              height: 60,
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: SpinKitThreeBounce(
                  color: Theme.of(context).brightness == Brightness.light
                      ? AppColor.black
                      : AppColor.white,
                  size: 30,
                ),
              ),
            ),
          ),
          AppSizes.h(10),
          Text(
            title.toString(),
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          AppSizes.h(10),
          Text(
            subtitile.toString(),
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}
