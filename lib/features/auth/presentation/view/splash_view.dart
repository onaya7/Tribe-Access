// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutternativedata/entities/fn_device_info.dart';
import 'package:flutternativedata/entities/fn_memory_info.dart';
import 'package:flutternativedata/entities/fn_package_info.dart';
import 'package:flutternativedata/flutternativedata.dart';
import 'package:tribe/config/navigators/routes_manager.dart';
import 'package:tribe/core/components/custom_scaffold.dart';
import 'package:tribe/core/constants/app_color.dart';
import 'package:tribe/core/helpers/ui_helpers.dart';
import 'package:tribe/core/injections/injection.dart';
import 'package:tribe/core/local_data/local_data_storage.dart';
import 'package:tribe/core/local_data/model/devicedetails_model.dart';
import 'package:tribe/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:tribe/gen/assets.gen.dart';
import 'package:tribe/l10n/l10n.dart';
import 'package:tribe/utils/logger.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  FNDeviceInfo? fnDeviceInfo;
  FNMemoryInfo? fnMemoryInfo;
  FNPackageInfo? fnPackageInfo;
  LocalDataStorage localDataStorage = sl<LocalDataStorage>();

  @override
  void initState() {
    super.initState();
    _initPackageInfo();
    context.read<ProfileBloc>().add(const GetUserEvent());
  }

  Future<void> _initPackageInfo() async {
    fnDeviceInfo = await sl<Flutternativedata>().getDeviceInfo();
    fnMemoryInfo = await sl<Flutternativedata>().getMemoryInfo();
    fnPackageInfo = await sl<Flutternativedata>().getPackageInfo();
    // final deviceToken = await sl<FirebaseMessagingService>().getToken();
    final details = DeviceDetailsModel(
      osVersion: fnDeviceInfo!.systemVersion,
      deviceName: fnDeviceInfo!.deviceName,
      deviceType: fnDeviceInfo!.deviceModel,
      versionCode: fnPackageInfo!.versionCode,
      // notificationToken: deviceToken,
      phoneId: fnDeviceInfo!.deviceID,
      buildNumber: fnPackageInfo!.versionName,
    );

    await localDataStorage.setDeviceDetails(value: details);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return BlocConsumer<ProfileBloc, ProfileState>(
      listener: (context, state) async {
        if (state.status == ProfileStatus.getUserSuccess) {
          final isLoggedIn = await localDataStorage.getIsLoggedIn();
          if (isLoggedIn == true) {
            logger.i('User logged in');
            logger.i(await localDataStorage.getAccessToken());
            UiHelpers.navigateToPageAndRemoveUntil(context, RoutesPath.dashboardRoute);
          } else {
            logger.i('User not logged in');
            UiHelpers.navigateToPageAndRemoveUntil(context, RoutesPath.onboardingRoute);
          }
        } else if (state.status == ProfileStatus.getUserError) {
          if (state.errorMessage.startsWith('Please')) {
            UiHelpers.navigateToPageAndRemoveUntil(context, RoutesPath.onboardingRoute);
            UiHelpers.showToast(context, 'error', l10n.internetError);
          } else {
            UiHelpers.navigateToPageAndRemoveUntil(context, RoutesPath.onboardingRoute);
          }
        }
      },
      builder: (context, state) {
        return CustomScaffold(
          backgroundColor: AppColor.black,
          body: Container(
            padding: const EdgeInsets.only(bottom: 30),
            // color: Colors.black,
            child: Column(
              children: <Widget>[
                Expanded(
                  child: Center(
                    child: SizedBox(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: <Widget>[
                          Assets.images.appLogo
                              .image(
                                width: 300,
                                height: 300,
                              )
                              .animate()
                              .flipH(
                                delay: 100.ms,
                                duration: 500.ms,
                              )
                              .then(
                                delay: 500.ms,
                              ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(
                  height: 20,
                  width: 20,
                  child: CircularProgressIndicator.adaptive(
                    valueColor: AlwaysStoppedAnimation<Color>(
                      AppColor.white,
                    ),
                    strokeWidth: 2.5,
                  ),
                )
                // if (fnDeviceInfo == null || fnPackageInfo == null || fnMemoryInfo == null)
                //   const SizedBox(
                //     height: 20,
                //     width: 20,
                //     child: CircularProgressIndicator.adaptive(
                //       valueColor: AlwaysStoppedAnimation<Color>(
                //         AppColor.white,
                //       ),
                //       strokeWidth: 2.5,
                //     ),
                //   )
                // else
                //   Text(
                //     'v ${fnPackageInfo!.versionName}+${fnPackageInfo!.versionCode}',
                //     style: const TextStyle(
                //       color: AppColor.white,
                //       fontSize: 16,
                //       fontWeight: FontWeight.w600,
                //     ),
                //   ),
              ],
            ),
          ),
        );
      },
    );
  }
}
