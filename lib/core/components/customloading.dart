import 'package:flutter/material.dart';
import 'package:tribe/core/constants/app_size.dart';
import 'package:tribe/gen/assets.gen.dart';

class CustomLoading extends StatelessWidget {
  const CustomLoading({super.key, this.title, this.subtitile = 'This will only take few seconds'});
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
              child: Assets.images.walkingTicky.image(width: 300, height: 300),
              // child: Padding(
              //   padding: const EdgeInsets.all(10),
              //   child: SpinKitThreeBounce(
              //     color: Theme.of(context).brightness == Brightness.light ? AppColor.black : AppColor.white,
              //     size: 30,
              //   ),
              // ),
            ),
          ),
          AppSizes.h(10),
          if (title != null) ...[
            Text(title.toString(), style: Theme.of(context).textTheme.headlineMedium),
            AppSizes.h(10),
          ],
          Text(subtitile.toString(), style: Theme.of(context).textTheme.bodySmall),
        ],
      ),
    );
  }
}
