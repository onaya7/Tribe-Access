import 'package:flutter/material.dart';
import 'package:tribe/core/constants/app_color.dart';
import 'package:tribe/core/constants/app_size.dart';
import 'package:tribe/gen/assets.gen.dart';

class EventCard extends StatelessWidget {
  const EventCard({
    required this.imgUrl,
    required this.title,
    required this.event,
    required this.venue,
    required this.hostImgUrl,
    required this.hostName,
    required this.eventTime,
    this.showBadge = false,
    super.key,
  });
  final String imgUrl;
  final String title;
  final String event;
  final String venue;
  final String hostImgUrl;
  final String hostName;
  final bool showBadge;
  final String eventTime;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 153,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: AppColor.borderColor2,
        ),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(10),
              bottomLeft: Radius.circular(10),
            ),
            child: Image.asset(
              imgUrl,
              width: 112,
              height: 153,
              fit: BoxFit.cover,
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  margin: const EdgeInsets.fromLTRB(16, 16, 10, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                              overflow: TextOverflow.ellipsis,
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                      AppSizes.h(8),
                      Text(
                        '$event/$venue',
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                              overflow: TextOverflow.ellipsis,
                              fontWeight: FontWeight.w400,
                            ),
                      ),
                      AppSizes.h(8),
                      Row(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Image.asset(
                              Assets.images.img2.path,
                              width: 25,
                              height: 25,
                              fit: BoxFit.cover,
                            ),
                          ),
                          AppSizes.w(8),
                          Text(
                            hostName,
                            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                  overflow: TextOverflow.ellipsis,
                                  fontWeight: FontWeight.w400,
                                ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                if (showBadge)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                        decoration: BoxDecoration(
                          color: AppColor.greenDark11,
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(10),
                            bottomRight: Radius.circular(10),
                          ),
                          border: Border.all(
                            color: AppColor.greenDark8,
                          ),
                        ),
                        child: Row(
                          children: [
                            Assets.icons.clock.svg(),
                            AppSizes.w(8),
                            Text(
                              eventTime,
                              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                    color: AppColor.white,
                                    fontWeight: FontWeight.w600,
                                  ),
                            ),
                          ],
                        ),
                      )
                    ],
                  )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
