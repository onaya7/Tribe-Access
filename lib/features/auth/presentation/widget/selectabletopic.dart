import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:tribe/core/constants/app_color.dart';
import 'package:tribe/features/auth/data/models/activity.dart';

class SelectableTopic extends StatelessWidget {
  const SelectableTopic({
    required this.activity,
    required this.onTap,
    super.key,
  });
  final Activity activity;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(2),
          decoration: BoxDecoration(
            color: activity.selected ? AppColor.primary : AppColor.surface,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: activity.selected ? AppColor.primary : AppColor.outline,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Icon(
                activity.icon,
                color: activity.selected ? Colors.white : Colors.grey[300],
              ),
              const Gap(5),
              Flexible(
                child: Text(
                  activity.name,
                  style: TextStyle(
                    color: activity.selected ? Colors.white : Colors.grey[300],
                  ),
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
              ),
            ],
          ),
        )
        // .animate()
        // .scaleXY(
        //   delay: 100.ms,
        //   duration: 500.ms,
        // )
        // .then(
        //   delay: 500.ms,
        // ),
        );
  }
}
