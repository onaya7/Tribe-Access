import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tribe/core/components/custom_appbar.dart';
import 'package:tribe/core/components/custom_scaffold.dart';
import 'package:tribe/core/components/customloading.dart';
import 'package:tribe/core/constants/app_size.dart';
import 'package:tribe/core/helpers/ui_helpers.dart';
import 'package:tribe/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:tribe/features/profile/presentation/widget/checkboxrow.dart';
import 'package:tribe/l10n/l10n.dart';
import 'package:tribe/utils/logger.dart';

class NotificationsView extends StatefulWidget {
  const NotificationsView({super.key});

  @override
  State<NotificationsView> createState() => _NotificationsViewState();
}

class _NotificationsViewState extends State<NotificationsView> {
  late List<CheckboxModel> details;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final user = context.watch<ProfileBloc>().state.user;
    final l10n = context.l10n;
    details = [
      CheckboxModel(
        title: l10n.neweventnearyou,
        isChecked: user.newEventsNearYou ?? false,
        key: 'newEventsNearYou',
      ),
      CheckboxModel(
        title: l10n.eventsbasedonyourinterests,
        isChecked: user.eventsBasedOnInterest ?? false,
        key: 'eventsBasedOnInterest',
      ),
      CheckboxModel(
        title: l10n.remainderforattendingevents,
        isChecked: user.reminders ?? false,
        key: 'reminders',
      ),
      CheckboxModel(
        title: l10n.exclusiveoffersdiscounts,
        isChecked: user.offersDiscounts ?? false,
        key: 'offersDiscounts',
      ),
      CheckboxModel(
        title: l10n.appupdatesannouncement,
        isChecked: user.appUpdates ?? false,
        key: 'appUpdates',
      ),
    ];
  }

  void _updateNotificationPreference(String key, bool value) {
    context.read<ProfileBloc>().add(
          ProfileEvent.updateNotificationPreference(
            preferenceName: key,
            value: value,
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    final user = context.watch<ProfileBloc>().state.user;
    logger.d(user);
    final l10n = context.l10n;
    return CustomScaffold(
      appBar: const CustomAppBar(),
      body: BlocConsumer<ProfileBloc, ProfileState>(
        listener: (context, state) {
          if (state.status == ProfileStatus.updateNotificationPreferenceError) {
            if (state.errorMessage.startsWith('Please')) {
              UiHelpers.showToast(context, 'error', l10n.internetError);
            } else {
              UiHelpers.showToast(context, 'error', 'Error updating notification preferences');
            }
          } else if (state.status == ProfileStatus.updateNotificationPreferenceSuccess) {
            UiHelpers.showToast(context, 'success', 'Notification preferences updated successfully');
            context.read<ProfileBloc>().add(const ProfileEvent.getUser());
          }
        },
        builder: (context, state) {
          if (state.status == ProfileStatus.updateNotificationPreferenceLoading ||
              state.status == ProfileStatus.getUserLoading) {
            return const CustomLoading(
              title: 'Saving your preferences',
              subtitile: 'Please wait...',
            );
          }
          return SingleChildScrollView(
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.fromLTRB(15, 20, 15, 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.notifications,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
                      ),
                      AppSizes.h(20),
                      ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: details.length,
                        itemBuilder: (context, index) {
                          return CheckboxRow(
                            title: details[index].title,
                            isChecked: details[index].isChecked,
                            onChanged: (bool? value) {
                              _updateNotificationPreference(
                                details[index].key,
                                value ?? false,
                              );
                            },
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class CheckboxModel {
  CheckboxModel({required this.title, required this.isChecked, required this.key});
  final String title;
  bool isChecked;
  final String key;
}
