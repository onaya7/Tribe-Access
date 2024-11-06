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

class DataPrivacyView extends StatefulWidget {
  const DataPrivacyView({super.key});

  @override
  State<DataPrivacyView> createState() => _DataPrivacyViewState();
}

class _DataPrivacyViewState extends State<DataPrivacyView> {
  late List<DataPrivacyModel> details;
  late List<BlockedAccountModel> blockedAccounts;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final user = context.watch<ProfileBloc>().state.user;
    final l10n = context.l10n;
    details = [
      DataPrivacyModel(
        title: l10n.shareanonymizeddata,
        isChecked: user.sharePrivateData ?? false,
      ),
    ];

    blockedAccounts = [
      BlockedAccountModel(title: 'Jane Doe'),
      BlockedAccountModel(title: 'Mike Smith'),
      BlockedAccountModel(title: 'Good Luck Cafe'),
      BlockedAccountModel(title: 'Studio Flower'),
    ];
  }

  void _updateDataPrivacy(String key, bool value) {
    context.read<ProfileBloc>().add(
          ProfileEvent.updateSharePrivateData(
            sharePrivateData: value,
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return CustomScaffold(
      appBar: const CustomAppBar(),
      body: BlocConsumer<ProfileBloc, ProfileState>(
        listener: (context, state) {
          if (state.status == ProfileStatus.updateSharePrivateDataError) {
            UiHelpers.showToast(
                'error', 'Error updating data privacy preferences');
          } else if (state.status ==
              ProfileStatus.updateSharePrivateDataSuccess) {
            UiHelpers.showToast(
                'success', 'Data privacy preferences updated successfully');
            context.read<ProfileBloc>().add(const ProfileEvent.getUser());
          }
        },
        builder: (context, state) {
          if (state.status == ProfileStatus.updateSharePrivateDataLoading ||
              state.status == ProfileStatus.getUserLoading) {
            return const CustomLoading(
              title: 'Saving your preferences',
              subtitile: 'Please wait...',
            );
          }
          return SingleChildScrollView(
            child: Container(
              padding: const EdgeInsets.fromLTRB(15, 20, 15, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.dataprivacy,
                    style: Theme.of(context)
                        .textTheme
                        .titleMedium
                        ?.copyWith(fontWeight: FontWeight.w600),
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
                          // setState(() {
                          //   details[index].isChecked = value ?? false;
                          // });
                          _updateDataPrivacy(
                              details[index].title, value ?? false);
                        },
                      );
                    },
                  ),
                  // Text(
                  //   l10n.blockedaccounts,
                  //   style: Theme.of(context)
                  //       .textTheme
                  //       .titleMedium
                  //       ?.copyWith(fontWeight: FontWeight.w600),
                  // ),
                  // ListView.builder(
                  //   shrinkWrap: true,
                  //   physics: const NeverScrollableScrollPhysics(),
                  //   itemCount: blockedAccounts.length,
                  //   itemBuilder: (context, index) {
                  //     return BlockedAccountTile(
                  //       title: blockedAccounts[index].title,
                  //       onTap: () {},
                  //     );
                  //   },
                  // ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class DataPrivacyModel {
  DataPrivacyModel({required this.title, required this.isChecked});
  final String title;
  bool isChecked;
}

class BlockedAccountModel {
  BlockedAccountModel({required this.title});
  final String title;
}
