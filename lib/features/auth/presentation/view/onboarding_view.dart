import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:tribe/config/navigators/routes_names.dart';
import 'package:tribe/config/navigators/routes_path.dart';
import 'package:tribe/core/components/custom_button.dart';
import 'package:tribe/core/components/custom_scaffold.dart';
import 'package:tribe/core/components/custom_upgrade_alert.dart';
import 'package:tribe/core/constants/app_color.dart';
import 'package:tribe/core/helpers/ui_helpers.dart';
import 'package:tribe/core/services/force_update_service/cubit/force_update_cubit.dart';
import 'package:tribe/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:tribe/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:tribe/gen/assets.gen.dart';
import 'package:tribe/l10n/l10n.dart';

class OnBoardingView extends StatefulWidget {
  const OnBoardingView({super.key});

  @override
  State<OnBoardingView> createState() => _OnBoardingViewState();
}

class _OnBoardingViewState extends State<OnBoardingView> {
  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocListener<ForceUpdateCubit, ForceUpdateState>(
      listener: (context, state) {
        state.maybeWhen(
          orElse: () => null,
          recommended: () => CustomUpgradeAlert.show(
            context: context,
            isRequired: false,
            message:
                'New features and improvements await! We\'ve enhanced Tribe with better performance, new events and ticketing options, and fixed several bugs. Update now for the best experience.',
          ),
          required: () => CustomUpgradeAlert.show(
            context: context,
            isRequired: true,
            message:
                'Important update required: This version is no longer supported. To continue accessing Tribe services and ensure your account security, please update to the latest version immediately.',
          ),
        );
      },
      child: CustomScaffold(
        backgroundColor: AppColor.black,
        body: BlocConsumer<AuthBloc, AuthState>(
          listener: (context, state) {
            if (state.status == AuthStatus.googleAuthError) {
              if (state.errorMessage.startsWith('Please')) {
                UiHelpers.showToast(context, 'error', l10n.internetError);
              } else {
                UiHelpers.showToast(context, 'error', l10n.googleAuthError);
              }
            } else if (state.status == AuthStatus.googleAuthSuccess) {
              if (state.authModel?.user?.phoneVerified != true) {
                UiHelpers.navigateToPage(context, RoutesName.signUpRoute);
              } else {
                context.read<ProfileBloc>().add(const ProfileEvent.saveUser());
                UiHelpers.goToPage(context, RoutesPath.homeTab);
              }
            } else if (state.status == AuthStatus.appleAuthError) {
              if (state.errorMessage.startsWith('Please')) {
                UiHelpers.showToast(context, 'error', l10n.internetError);
              } else {
                UiHelpers.showToast(context, 'error', l10n.appleAuthError);
              }
            } else if (state.status == AuthStatus.appleAuthSuccess) {
              if (state.authModel?.user?.phoneVerified != true) {
                UiHelpers.navigateToPage(context, RoutesName.signUpRoute);
              } else {
                context.read<ProfileBloc>().add(const ProfileEvent.saveUser());
                UiHelpers.goToPage(context, RoutesPath.homeTab);
              }
            }
          },
          builder: (context, state) {
            return Column(
              children: <Widget>[
                Expanded(
                  child: Stack(
                    children: <Widget>[
                      Positioned(
                        child: SizedBox.expand(
                          child: Assets.images.onboarding1
                              .image(
                                fit: BoxFit.cover,
                              )
                              .animate()
                              .shimmer(
                                duration: 1000.ms,
                              ),
                        ),
                      ),
                      Positioned(
                        child: Container(
                          decoration: const BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [Color(0x00040404), Color(0xFF040404)],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
                  color: AppColor.black,
                  child: Column(
                    children: <Widget>[
                      ShaderMask(
                        shaderCallback: (bounds) => const LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [Color(0xFFFFFFF2), Color(0xff999999)],
                        ).createShader(bounds),
                        child: Text(
                          l10n.onboardingTitle,
                          style: Theme.of(context).textTheme.displayMedium?.copyWith(
                                fontWeight: FontWeight.w600,
                                color: AppColor.gray1,
                              ),
                        ).animate().fadeIn(
                              delay: 200.ms,
                              duration: 1000.ms,
                            ),
                      ),
                      const Gap(20),
                      SizedBox(
                        width: double.infinity,
                        child: CustomButton(
                          text: l10n.continueWithEmail,
                          hasLeadingIcon: true,
                          leadingIconPath: Assets.icons.mail.path,
                          textColor: AppColor.gray12,
                          backgroundColor: AppColor.gray5,
                          onPressed: () => UiHelpers.navigateToPage(context, RoutesName.signInRoute),
                        ).animate().fadeIn(
                              delay: 300.ms,
                              duration: 1000.ms,
                            ),
                      ),
                      if (Platform.isIOS)
                        Column(
                          children: [
                            const Gap(12),
                            SizedBox(
                              width: double.infinity,
                              child: CustomButton(
                                text: l10n.continueWithApple,
                                hasLeadingIcon: true,
                                leadingIconPath: Assets.icons.appLogo.path,
                                leadingIconColor: AppColor.gray1,
                                borderColor: AppColor.gray1,
                                textColor: AppColor.gray1,
                                backgroundColor: Colors.transparent,
                                onPressed: () => appleSignin(),
                                isLoading: state.status == AuthStatus.appleAuthLoading,
                              ).animate().fadeIn(
                                    delay: 400.ms,
                                    duration: 1000.ms,
                                  ),
                            ),
                          ],
                        ),
                      const Gap(12),
                      SizedBox(
                        width: double.infinity,
                        child: CustomButton(
                          text: l10n.continueWithGoogle,
                          hasLeadingIcon: true,
                          leadingIconPath: Assets.icons.google.path,
                          leadingIconColor: AppColor.gray1,
                          borderColor: AppColor.gray1,
                          textColor: AppColor.gray1,
                          backgroundColor: Colors.transparent,
                          onPressed: () => googleSignin(),
                          isLoading: state.status == AuthStatus.googleAuthLoading,
                        ).animate().fadeIn(
                              delay: 500.ms,
                              duration: 1000.ms,
                            ),
                      ),
                      const Gap(12),
                      SizedBox(
                        width: 256,
                        child: Text(
                          l10n.termsAndPrivacy,
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w500,
                                color: AppColor.gray1,
                              ),
                        ).animate().fadeIn(
                              delay: 600.ms,
                              duration: 1000.ms,
                            ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  void googleSignin() {
    BlocProvider.of<AuthBloc>(context).add(const GoogleAuthEvent());
  }

  void appleSignin() {
    BlocProvider.of<AuthBloc>(context).add(const AppleAuthEvent());
  }
}
