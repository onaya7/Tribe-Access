import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:tribe/app/presentation/cubit/appview_cubit.dart';
import 'package:tribe/config/navigators/routes_names.dart';
import 'package:tribe/config/navigators/routes_path.dart';
import 'package:tribe/core/components/custom_appbar.dart';
import 'package:tribe/core/components/custom_circularavatar.dart';
import 'package:tribe/core/components/custom_ripple.dart';
import 'package:tribe/core/components/custom_scaffold.dart';
import 'package:tribe/core/components/customloading.dart';
import 'package:tribe/core/constants/app_color.dart';
import 'package:tribe/core/constants/app_size.dart';
import 'package:tribe/core/constants/enums.dart';
import 'package:tribe/core/helpers/ui_helpers.dart';
import 'package:tribe/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:tribe/features/user/profile/presentation/bloc/profile_bloc.dart';
import 'package:tribe/features/user/profile/presentation/widget/profilebtn.dart';
import 'package:tribe/features/user/profile/presentation/widget/profileheader.dart';
import 'package:tribe/features/user/profile/presentation/widget/profiletile.dart';
import 'package:tribe/l10n/l10n.dart';

class Profile extends StatelessWidget {
  const Profile({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    final billingandpayments = [
      {'title': 'Payout History', 'icon': Icons.notifications},
      {'title': 'Payout Setting', 'icon': Icons.receipt},
    ];

    final preferencesInterests = [
      {'title': l10n.preferredinterests, 'icon': Icons.favorite_border_outlined},
      {'title': l10n.notifications, 'icon': Icons.notifications_none_outlined},
      {'title': l10n.language, 'icon': Icons.language_outlined},
      {'title': 'Scan Tickets', 'icon': Icons.qr_code_scanner_outlined},
    ];

    final accountSettings = [
      {'title': l10n.dataprivacysettings, 'icon': Icons.lock_outline},
      {'title': l10n.accountdeletion, 'icon': Icons.delete_outline},
    ];

    final legalPolicies = [
      {'title': l10n.termsofservice, 'icon': Icons.article_outlined},
      {'title': l10n.privacypolicy, 'icon': Icons.privacy_tip_outlined},
    ];

    final logout = {'title': l10n.logout, 'icon': Icons.logout};

    return CustomScaffold(
      appBar: const CustomAppBar(useLeading: false, height: 25),
      body: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state.status == AuthStatus.logoutError) {
            UiHelpers.showToast(context, 'error', 'Logout Error');
          } else if (state.status == AuthStatus.logoutSuccess) {
            UiHelpers.navigateToPageAndRemoveUntil(context, RoutesName.onboardingRoute);
            UiHelpers.showToast(context, 'success', 'Logout Success');
          }
        },
        builder: (context, state) {
          if (state.status == AuthStatus.logoutLoading) {
            return const CustomLoading(title: 'Logging out...');
          }
          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                BlocBuilder<ProfileBloc, ProfileState>(
                  builder: (context, state) {
                    final currentRoute = GoRouterState.of(context).uri.path;
                    final heroTag = 'profilePic_$currentRoute';
                    return Container(
                      padding: const EdgeInsets.only(left: 16, right: 16, bottom: 28),
                      child: Row(
                        children: [
                          GestureDetector(
                            onTap: () {
                              UiHelpers.navigateToPage(
                                context,
                                RoutesName.profilePhotoRoute,
                                extra: {'imageUrl': state.user.picture ?? '', 'heroTag': heroTag},
                              );
                            },
                            child: Hero(
                              tag: heroTag,
                              child: CustomCircularAvatar(imageUrl: state.user.picture ?? ''),
                            ),
                          ),
                          AppSizes.w(16),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                UiHelpers.capitalizeFirstLetter(state.user.name ?? ''),
                                style: Theme.of(
                                  context,
                                ).textTheme.titleLarge?.copyWith(fontSize: 22, fontWeight: FontWeight.w700),
                              ),
                              AppSizes.h(8),
                              ProfileBtn(
                                title: l10n.editProfile,
                                onTap: () => UiHelpers.navigateToPage(context, RoutesName.editProfileRoute),
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                ),
                BlocBuilder<AppviewCubit, AppviewState>(
                  builder: (context, state) {
                    return state.maybeWhen(
                      setView: (type) {
                        if (type == AppView.host) {
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const ProfileHeader(title: 'Billing & Payments'),
                              ListView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: billingandpayments.length,
                                itemBuilder: (context, index) {
                                  return Profiletile(
                                    leadingIcon: billingandpayments[index]['icon']! as IconData,
                                    title: billingandpayments[index]['title']! as String,
                                    onTap: onBillingAndPayments(context, index),
                                  );
                                },
                              ),
                            ],
                          );
                        } else {
                          return const SizedBox.shrink();
                        }
                      },
                      orElse: () => const SizedBox.shrink(),
                    );
                  },
                ),
                ProfileHeader(title: l10n.preference),
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: preferencesInterests.length,
                  itemBuilder: (context, index) {
                    return Profiletile(
                      leadingIcon: preferencesInterests[index]['icon']! as IconData,
                      title: preferencesInterests[index]['title']! as String,
                      onTap: onPreferencesInterests(context, index),
                    );
                  },
                ),
                ProfileHeader(title: l10n.accountsettings),
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: accountSettings.length,
                  itemBuilder: (context, index) {
                    return Profiletile(
                      leadingIcon: accountSettings[index]['icon']! as IconData,
                      title: accountSettings[index]['title']! as String,
                      onTap: onAccountSettings(context, index),
                    );
                  },
                ),
                ProfileHeader(title: l10n.legalpolicies),
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: legalPolicies.length,
                  itemBuilder: (context, index) {
                    return Profiletile(
                      leadingIcon: legalPolicies[index]['icon']! as IconData,
                      title: legalPolicies[index]['title']! as String,
                      onTap: onLegalPolicies(index),
                    );
                  },
                ),
                Profiletile(
                  leadingIcon: logout['icon']! as IconData,
                  title: logout['title']! as String,
                  onTap: () => context.read<AuthBloc>().add(const AuthEvent.logout()),
                  removeSuffix: true,
                ),

                BlocConsumer<AppviewCubit, AppviewState>(
                  listener: (context, state) {
                    state.maybeWhen(
                      setView: (type) {
                        if (type == AppView.host) {
                          UiHelpers.goToPage(context, RoutesPath.hostHomeTab);
                        } else if (type == AppView.user) {
                          UiHelpers.goToPage(context, RoutesPath.homeTab);
                        }
                      },
                      orElse: () {},
                    );
                  },
                  builder: (context, state) {
                    final isHostView = state.maybeWhen(setView: (type) => type == AppView.host, orElse: () => false);
                    return Align(
                      child: CustomRipple(
                        onTap: () {
                          final newViewType = isHostView ? AppView.user : AppView.host;
                          context.read<AppviewCubit>().toggleView(type: newViewType);
                          UiHelpers.showToast(
                            context,
                            'success',
                            'Switched to ${newViewType == AppView.host ? 'Host' : 'User'} View',
                          );
                        },
                        borderRadius: 100,
                        color: Colors.transparent,
                        child: Container(
                          width: 170,
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: Theme.of(context).brightness == Brightness.light
                                  ? AppColor.black
                                  : AppColor.grey100,
                            ),
                          ),
                          child: Text(
                            isHostView ? 'Switch to User View' : 'Switch to Host View',
                            style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  void Function()? onBillingAndPayments(BuildContext context, int index) => switch (index) {
    0 => () => UiHelpers.navigateToPage(context, RoutesName.payoutHistoryRoute),
    1 => () => UiHelpers.navigateToPage(context, RoutesName.payoutSettingRoute),
    _ => null,
  };

  void Function()? onPreferencesInterests(BuildContext context, int index) => switch (index) {
    0 => () => UiHelpers.navigateToPage(context, RoutesName.preferredInterestsRoute),
    1 => () => UiHelpers.navigateToPage(context, RoutesName.notificationsRoute),
    2 => () => UiHelpers.navigateToPage(context, RoutesName.languageRoute),
    3 => () => UiHelpers.navigateToPage(context, RoutesName.scanticketRoute),
    _ => null,
  };

  void Function()? onAccountSettings(BuildContext context, int index) => switch (index) {
    0 => () => UiHelpers.navigateToPage(context, RoutesName.dataPrivacyRoute),
    1 => () => UiHelpers.navigateToPage(context, RoutesName.accountDeletionRoute),
    _ => null,
  };

  void Function()? onLegalPolicies(int index) => switch (index) {
    0 => () {},
    1 => () {},
    _ => null,
  };
}
