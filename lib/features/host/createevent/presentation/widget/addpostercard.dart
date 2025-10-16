import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tribe/core/components/custom_bottomsheet.dart';
import 'package:tribe/core/components/custom_mediapicker.dart';
import 'package:tribe/core/components/custom_ripple.dart';
import 'package:tribe/core/constants/app_color.dart';
import 'package:tribe/core/constants/app_size.dart';
import 'package:tribe/features/host/createevent/presentation/cubit/tevent_cubit.dart';
import 'package:tribe/features/host/createevent/presentation/cubit/uploadeventimage_cubit.dart';

class Addpostercard extends StatelessWidget {
  const Addpostercard({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomRipple(
      onTap: () => CustomBottomSheet.show(
        context,
        title: 'Select Event Media',
        child: CustomMultiPicker(
          onMediaPicked: (files) => _updateEventImage(context: context, imageFile: files),
        ),
      ),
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
                    style: Theme.of(
                      context,
                    ).textTheme.bodyMedium?.copyWith(fontSize: 13, fontWeight: FontWeight.w600, color: AppColor.white),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _updateEventImage({required BuildContext context, required List<File> imageFile}) {
    final eventId = context.read<TeventCubit>().state.maybeWhen(orElse: () => '', updateState: (event) => event?.id);
    if (eventId != null && eventId.isNotEmpty) {
      context.read<UploadeventimageCubit>().uploadEventImage(eventId: eventId, pathUrl: imageFile);
    }
  }
}
