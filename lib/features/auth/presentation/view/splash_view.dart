// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tribe/app/presentation/bloc/app_bloc.dart';
import 'package:tribe/config/navigators/navigators.dart';
import 'package:tribe/config/navigators/routes_names.dart';
import 'package:tribe/core/components/custom_scaffold.dart';
import 'package:tribe/core/constants/app_color.dart';
import 'package:tribe/core/helpers/ui_helpers.dart';
import 'package:tribe/core/injections/injection.dart';
import 'package:tribe/core/local_data/local_data_storage.dart';
import 'package:tribe/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:tribe/gen/assets.gen.dart';
import 'package:tribe/l10n/l10n.dart';
import 'package:tribe/utils/logger.dart';

class SplashView extends StatelessWidget {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final localDataStorage = sl<LocalDataStorage>();

    return BlocProvider(
      create: (context) => sl<AppBloc>()..add(const SaveDeviceDataEvent()),
      child: MultiBlocListener(
        listeners: [
          BlocListener<AppBloc, AppState>(
            listener: (context, state) async {
              if (state.status == AppStatus.saveDeviceDataSuccess) {
                context.read<ProfileBloc>().add(const GetUserEvent());
              } else if (state.status == AppStatus.saveDeviceDataError) {
                UiHelpers.showToast(context, 'error', 'An error occurred');
              }
            },
          ),
          BlocListener<ProfileBloc, ProfileState>(
            listener: (context, state) async {
              if (state.status == ProfileStatus.getUserSuccess) {
                final user = await localDataStorage.getUserDetails();
                logger.i('User Details: ${user.toJson()}');
                final isLoggedIn = await localDataStorage.getIsLoggedIn();
                logger.i('Is Logged In: $isLoggedIn');
                if (isLoggedIn == true) {
                  UiHelpers.goToPage(context, RoutesPath.homeTab);
                } else {
                  await Future<void>.delayed(const Duration(seconds: 1)).then((_) {
                    UiHelpers.navigateToPageAndRemoveUntil(context, RoutesName.onboardingRoute);
                  });
                }
              } else if (state.status == ProfileStatus.getUserError) {
                if (state.errorMessage.startsWith('Please')) {
                  UiHelpers.navigateToPageAndRemoveUntil(context, RoutesName.onboardingRoute);
                  UiHelpers.showToast(context, 'error', l10n.internetError);
                } else {
                  await Future<void>.delayed(const Duration(seconds: 1)).then((_) {
                    UiHelpers.navigateToPageAndRemoveUntil(context, RoutesName.onboardingRoute);
                  });
                }
              }
            },
          ),
        ],
        child: CustomScaffold(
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
                          Assets.images.appSplashanimation.image(
                            width: 200,
                            height: 200,
                          )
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
              ],
            ),
          ),
        ),
      ),
    );
  }
}
