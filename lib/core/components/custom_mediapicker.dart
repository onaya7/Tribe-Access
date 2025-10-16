import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:tribe/core/components/custom_button.dart';
import 'package:tribe/core/constants/app_color.dart';
import 'package:tribe/utils/logger.dart';

class CustomMultiPicker extends StatefulWidget {
  const CustomMultiPicker({required this.onMediaPicked, this.initialType = MediaType.images, super.key});
  final void Function(List<File>) onMediaPicked;
  final MediaType initialType;
  @override
  State<CustomMultiPicker> createState() => _CustomMultiPickerState();
}

class _CustomMultiPickerState extends State<CustomMultiPicker> {
  late MediaType selectedType;

  @override
  void initState() {
    super.initState();
    selectedType = widget.initialType;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        ToggleButtons(
          isSelected: [selectedType == MediaType.images, selectedType == MediaType.videos],
          onPressed: (index) {
            setState(() {
              selectedType = MediaType.values[index];
            });
          },
          borderRadius: BorderRadius.circular(8),
          selectedColor: AppColor.white,
          fillColor: AppColor.primary.withValues(alpha: 0.8),
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                'Images',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                'Videos',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        SizedBox(
          width: double.infinity,
          child: CustomButton(
            onPressed: () {
              Navigator.pop(context);
              if (selectedType == MediaType.images) {
                pickImages(context, widget.onMediaPicked);
              } else if (selectedType == MediaType.videos) {
                pickVideos(context, widget.onMediaPicked);
              } else {
                pickImages(context, widget.onMediaPicked);
              }
            },
            text: 'Select',
          ),
        ),
      ],
    );
  }

  final picker = ImagePicker();

  Future<void> pickImages(BuildContext context, void Function(List<File>) onPicked) async {
    final pickedImages = await picker.pickMultiImage();
    final files = pickedImages.map((xfile) => File(xfile.path)).toList();
    if (files.isNotEmpty) {
      onPicked(files);
    } else {
      logger.e('No images selected.');
    }
  }

  Future<void> pickVideos(BuildContext context, void Function(List<File>) onPicked) async {
    // image_picker does not support multi-video, so pick one at a time
    final pickedVideo = await picker.pickVideo(source: ImageSource.gallery);
    if (pickedVideo != null) {
      onPicked([File(pickedVideo.path)]);
    } else {
      logger.e('No video selected.');
    }
  }
}

enum MediaType { images, videos }
