import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:tribe/core/components/custom_ripple.dart';
import 'package:tribe/core/constants/app_color.dart';
import 'package:tribe/core/helpers/ui_helpers.dart';
import 'package:tribe/utils/logger.dart';

class CustomImagePicker {
  final picker = ImagePicker();

  Future<dynamic> pickImage(BuildContext context, ImageSource source,
      dynamic Function(File) onImagePicked) async {
    final pickedFile = await picker.pickImage(source: source);

    if (pickedFile != null) {
      onImagePicked(File(pickedFile.path));
    } else {
      logger.e('No image selected.');
    }
  }

  Future<dynamic> showOptions(
      BuildContext context, dynamic Function(File) onImagePicked) async {
    await showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return Container(
          width: MediaQuery.of(context).size.width,
          height: 220,
          decoration: BoxDecoration(
            color: Theme.of(context).brightness == Brightness.light
                ? AppColor.white
                : AppColor.black11,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(24),
              topRight: Radius.circular(24),
            ),
          ),
          child: Column(
            children: <Widget>[
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 21, 20, 0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Upload photo',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                    ),
                    IconButton(
                      onPressed: () => UiHelpers.popPage(),
                      icon: const Icon(Icons.cancel),
                    )
                  ],
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              CustomRipple(
                onTap: () {
                  Navigator.pop(context);
                  pickImage(context, ImageSource.gallery, onImagePicked);
                },
                color: Colors.transparent,
                borderRadius: 5,
                child: Container(
                  padding: const EdgeInsets.fromLTRB(20, 13, 20, 13),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: <Widget>[
                      Icon(
                        Icons.phone_iphone_rounded,
                        color: Theme.of(context).brightness == Brightness.light
                            ? AppColor.black
                            : AppColor.white,
                      ),
                      const SizedBox(
                        width: 16,
                      ),
                      Text(
                        'From device',
                        style: TextStyle(
                          fontWeight: FontWeight.w400,
                          color:
                              Theme.of(context).brightness == Brightness.light
                                  ? AppColor.black
                                  : AppColor.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(
                height: 18,
              ),
              CustomRipple(
                onTap: () {
                  Navigator.pop(context);
                  pickImage(context, ImageSource.camera, onImagePicked);
                },
                color: Colors.transparent,
                borderRadius: 5,
                child: Container(
                  padding: const EdgeInsets.fromLTRB(20, 13, 20, 13),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: <Widget>[
                      Icon(
                        Icons.camera_alt_rounded,
                        color: Theme.of(context).brightness == Brightness.light
                            ? AppColor.black
                            : AppColor.white,
                      ),
                      const SizedBox(
                        width: 16,
                      ),
                      Text(
                        'Open camera',
                        style: TextStyle(
                          fontWeight: FontWeight.w400,
                          color:
                              Theme.of(context).brightness == Brightness.light
                                  ? AppColor.black
                                  : AppColor.white,
                          letterSpacing: -0.30,
                          height: 0,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
