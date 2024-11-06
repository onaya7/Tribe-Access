import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:tribe/config/navigators/routes_manager.dart';
import 'package:tribe/core/components/custom_appbar.dart';
import 'package:tribe/core/components/custom_button.dart';
import 'package:tribe/core/components/custom_scaffold.dart';
import 'package:tribe/core/constants/app_color.dart';
import 'package:tribe/core/helpers/ui_helpers.dart';
import 'package:tribe/features/auth/data/models/activity.dart';
import 'package:tribe/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:tribe/features/auth/presentation/widget/selectabletopic.dart';
import 'package:tribe/l10n/l10n.dart';
import 'package:tribe/utils/logger.dart';

class TopicView extends StatefulWidget {
  const TopicView({super.key});

  @override
  State<TopicView> createState() => _TopicViewState();
}

class _TopicViewState extends State<TopicView> {
  final List<Activity> activities = [
    Activity(icon: Icons.directions_walk, name: 'Hiking'),
    Activity(icon: Icons.directions_bike, name: 'Biking'),
    Activity(icon: Icons.music_note, name: 'Dancing'),
    Activity(icon: Icons.local_cafe, name: 'Café'),
    Activity(icon: Icons.local_bar, name: 'Bar'),
    Activity(icon: Icons.local_movies, name: 'Movies'),
    Activity(icon: Icons.local_activity, name: 'Activity'),
    Activity(icon: Icons.local_dining, name: 'Dining'),
    Activity(icon: Icons.local_florist, name: 'Florist'),
    Activity(icon: Icons.local_grocery_store, name: 'Grocery'),
    Activity(icon: Icons.local_hospital, name: 'Hospital'),
    Activity(icon: Icons.local_laundry_service, name: 'Laundry'),
    Activity(icon: Icons.local_library, name: 'Library'),
    Activity(icon: Icons.local_mall, name: 'Mall'),
  ];

  final List<Activity> selectedActivities = [];

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return CustomScaffold(
      appBar: CustomAppBar(
        onPressed: () => Navigator.of(context).pop(),
      ),
      body: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state.status == AuthStatus.updateUserError) {
            UiHelpers.showToast('Error', state.errorMessage);
          } else if (state.status == AuthStatus.updateUserSuccess) {
            UiHelpers.navigateToPage(RoutesManager.welcomeRoute);
          }
        },
        builder: (context, state) {
          return SafeArea(
            child: Column(
              children: <Widget>[
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(15, 20, 15, 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.interestsTitle,
                          style: Theme.of(context).textTheme.headlineMedium,
                        ),
                        const Gap(4),
                        Text(
                          l10n.interestsDesc,
                          style:
                              Theme.of(context).textTheme.titleMedium?.copyWith(
                                    color: AppColor.gray9,
                                  ),
                        ),
                        Expanded(
                          child: GridView.builder(
                            padding: const EdgeInsets.only(top: 20),
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 3,
                              crossAxisSpacing: 10,
                              mainAxisSpacing: 10,
                              childAspectRatio: 3,
                            ),
                            itemCount: activities.length,
                            itemBuilder: (context, index) {
                              return SelectableTopic(
                                activity: activities[index],
                                onTap: () {
                                  setState(() {
                                    if (activities[index].selected) {
                                      selectedActivities.removeWhere(
                                        (item) =>
                                            item.name == activities[index].name,
                                      );
                                      activities[index].selected = false;
                                    } else {
                                      selectedActivities.add(activities[index]);
                                      activities[index].selected = true;
                                    }
                                  });
                                  logger.d(
                                    'Activity ${activities[index].name} selected',
                                  );
                                },
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(
                    left: 15,
                    right: 15,
                    top: 12,
                    bottom: 20,
                  ),
                  child: CustomButton(
                    text:
                        '${selectedActivities.length}/${activities.length} ${l10n.selected}',
                    textColor: selectedActivities.length >= 3
                        ? (Theme.of(context).brightness == Brightness.light
                            ? AppColor.white
                            : AppColor.black)
                        : (Theme.of(context).brightness == Brightness.light
                            ? AppColor.black
                            : AppColor.gray9),
                    backgroundColor: selectedActivities.length >= 3
                        ? (Theme.of(context).brightness == Brightness.light
                            ? AppColor.black
                            : AppColor.white)
                        : (Theme.of(context).brightness == Brightness.light
                            ? AppColor.gray5
                            : AppColor.gray12),
                    onPressed: selectedActivities.length >= 3
                        ? () => _handleButtonPress()
                        : null,
                    isLoading: state.status == AuthStatus.updateUserLoading,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  void _handleButtonPress() {
    final interests =
        selectedActivities.map((activity) => activity.name).toList();
    final state = context.read<AuthBloc>().state;
    BlocProvider.of<AuthBloc>(context).add(
      UpdateUserEvent(
        name: state.name,
        dateOfBirth: state.dateOfBirth,
        bio: state.bio,
        interests: interests,
      ),
    );
  }
}
