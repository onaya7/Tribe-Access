import 'package:flutter/material.dart';
import 'package:tribe/core/components/custom_button.dart';
import 'package:tribe/core/constants/app_color.dart';
import 'package:tribe/core/constants/app_size.dart';
import 'package:tribe/core/helpers/ui_helpers.dart';

class CustomUpgradeAlert {
  const CustomUpgradeAlert._();

  static void show({
    required BuildContext context,
    required bool isRequired,
    required String message,
  }) {
    // final storeUrl = Platform.isIOS
    //     ? 'https://apps.apple.com/us/app/oja-now/id6444134665'
    //     : 'https://play.google.com/store/apps/details?id=com.ojanow.app.oja&pcampaignid=web_share';
    const storeUrl = 'https://www.google.com';
    showDialog<dynamic>(
      context: context,
      barrierDismissible: !isRequired,
      builder: (context) {
        return PopScope(
          canPop: !isRequired,
          child: Dialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(28),
            ),
            insetPadding: const EdgeInsets.symmetric(horizontal: 20),
            backgroundColor: Colors.white,
            child: Container(
              height: 300,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(30),
              ),
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.warning_amber_outlined,
                    color: AppColor.primary,
                    size: 50,
                  ),
                  AppSizes.h(14),
                  Text(
                    isRequired ? 'Update Required' : 'Update Available',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColor.black,
                    ),
                  ),
                  AppSizes.h(10),
                  Text(
                    message,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: AppColor.black,
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  AppSizes.h(20),
                  if (isRequired)
                    SizedBox(
                      width: 250,
                      child: CustomButton(
                        onPressed: () => UiHelpers.launchUrl(storeUrl),
                        text: 'Update Now',
                        textColor: AppColor.white,
                        borderRadius: 10,
                        backgroundColor: AppColor.primary,
                      ),
                    )
                  else
                    Row(
                      children: [
                        Expanded(
                          child: CustomButton(
                            onPressed: () => UiHelpers.launchUrl(storeUrl),
                            text: 'Update Now',
                            textColor: AppColor.white,
                            borderRadius: 10,
                            backgroundColor: AppColor.primary,
                          ),
                        ),
                        AppSizes.w(10),
                        Expanded(
                          child: CustomButton(
                            onPressed: () => UiHelpers.popPage(context),
                            text: 'Continue',
                            textColor: AppColor.black,
                            borderRadius: 10,
                            backgroundColor: AppColor.white,
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
