import 'package:flutter/material.dart';
import 'package:tribe/core/components/custom_cachedimage.dart';
import 'package:tribe/core/components/custom_ripple.dart';
import 'package:tribe/core/constants/app_color.dart';
import 'package:tribe/core/constants/app_size.dart';

class EventStep2 extends StatelessWidget {
  const EventStep2({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        Text(
          'Add Media*',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 20, fontWeight: FontWeight.w600),
        ),
        AppSizes.h(10),
        Row(
          children: [
            Expanded(
              child: SizedBox(
                height: 328,
                child: ListView.separated(
                  separatorBuilder: (context, index) => AppSizes.w(10),
                  scrollDirection: Axis.horizontal,
                  itemCount: 5,
                  itemBuilder: (context, index) {
                    if (index == 0) {
                      return CustomRipple(
                        onTap: () {},
                        color: AppColor.grey200,
                        borderRadius: 8,
                        child: Container(
                          decoration: BoxDecoration(color: Colors.transparent, borderRadius: BorderRadius.circular(8)),
                          width: 241,
                          height: 328,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SizedBox(
                                width: 128,
                                child: Column(
                                  children: [
                                    const Icon(Icons.add_circle_outline, color: AppColor.white, size: 30),
                                    AppSizes.h(12),
                                    Text(
                                      'Add Poster Image or Video',
                                      textAlign: TextAlign.center,
                                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w600,
                                        color: AppColor.white,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }
                    return CustomCachedImage.rectangle(
                      borderRadius: BorderRadius.circular(8),
                      height: 328,
                      width: 230,
                      imageUrl: 'https://www.clubcrawlers.com/designedit/cache/events/21695/1000_flyer_image002_2.jpg',
                    );
                  },
                ),
              ),
            ),
          ],
        ),
        AppSizes.h(10),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomRipple(
              onTap: () {},
              borderRadius: 8,
              color: Colors.transparent,
              child: Container(
                color: Colors.transparent,
                alignment: Alignment.center,
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                child: Row(
                  children: [
                    const Icon(Icons.delete_rounded, color: AppColor.red, size: 20),
                    AppSizes.w(5),
                    Text(
                      'Remove Media',
                      textAlign: TextAlign.center,
                      style: Theme.of(
                        context,
                      ).textTheme.bodyMedium?.copyWith(fontSize: 13, fontWeight: FontWeight.w600, color: AppColor.red),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
