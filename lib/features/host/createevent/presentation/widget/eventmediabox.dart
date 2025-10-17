import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tribe/core/components/custom_cachedimage.dart';
import 'package:tribe/core/components/custom_ripple.dart';
import 'package:tribe/core/components/custom_videoplayer.dart';
import 'package:tribe/core/constants/app_color.dart';
import 'package:tribe/core/constants/app_size.dart';
import 'package:tribe/features/host/createevent/presentation/cubit/deleteeventimage_cubit.dart';

class EventMediaBox extends StatelessWidget {
  const EventMediaBox({required this.imageUrl, required this.eventId, super.key});
  final String imageUrl;
  final String eventId;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (imageUrl.contains('mp4'))
           ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: SizedBox(
                height: 360,
                width: 230,
                child: CustomVideoPlayer(videoUrl: imageUrl, videoSourceType: VideoSourceType.network),
              ),
            )
        else
          CustomCachedImage.rectangle(
            borderRadius: BorderRadius.circular(8),
            height: 360,
            width: 230,
            imageUrl: imageUrl,
          ),
        AppSizes.h(10),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomRipple(
              onTap: () => _removeMedia(context),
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

  void _removeMedia(BuildContext context) {
    context.read<DeleteeventimageCubit>().deleteEventImage(eventId: eventId, pathUrl: imageUrl);
  }
}
