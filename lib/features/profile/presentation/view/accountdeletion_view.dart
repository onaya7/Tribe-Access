import 'package:flutter/material.dart';
import 'package:tribe/config/navigators/navigators.dart';
import 'package:tribe/core/components/custom_appbar.dart';
import 'package:tribe/core/components/custom_button.dart';
import 'package:tribe/core/components/custom_scaffold.dart';
import 'package:tribe/core/constants/app_color.dart';
import 'package:tribe/core/constants/app_size.dart';
import 'package:tribe/core/helpers/ui_helpers.dart';
import 'package:tribe/l10n/l10n.dart';

class AccountDeletionView extends StatelessWidget {
  const AccountDeletionView({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return CustomScaffold(
      appBar: const CustomAppBar(),
      body: SingleChildScrollView(
        child: Container(
          padding: const EdgeInsets.fromLTRB(15, 20, 15, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.accountdeletion,
                style: Theme.of(context)
                    .textTheme
                    .titleMedium
                    ?.copyWith(fontWeight: FontWeight.w600),
              ),
              AppSizes.h(20),
              Text(
                'We’re sorry to see you go! By deleting your account, you will permanently remove all of your personal data from our system, including:',
                style: Theme.of(context)
                    .textTheme
                    .titleSmall
                    ?.copyWith(fontWeight: FontWeight.w500),
              ),
              AppSizes.h(20),
              Text(
                '• Your profile information\n• Event history and RSVPs\n• Saved preferences and settings\n• Any payment information (if stored)',
                style: Theme.of(context)
                    .textTheme
                    .titleSmall
                    ?.copyWith(fontWeight: FontWeight.w500),
              ),
              AppSizes.h(20),
              Text(
                'Once your account is deleted:',
                style: Theme.of(context)
                    .textTheme
                    .titleSmall
                    ?.copyWith(fontWeight: FontWeight.w500),
              ),
              AppSizes.h(20),
              Text(
                '• You will no longer have access to your event history or saved preferences.\n• Any upcoming event registrations will be canceled.\n• This action is irreversible. You will need to create a new account to use the app again.',
                style: Theme.of(context)
                    .textTheme
                    .titleSmall
                    ?.copyWith(fontWeight: FontWeight.w500),
              ),
              AppSizes.h(20),
              Text(
                'Are you sure you want to delete your account?',
                style: Theme.of(context)
                    .textTheme
                    .titleSmall
                    ?.copyWith(fontWeight: FontWeight.w600),
              ),
              AppSizes.h(20),
              CustomButton(
                text: 'Continue',
                textColor: (Theme.of(context).brightness == Brightness.light
                    ? AppColor.black
                    : AppColor.white),
                backgroundColor:
                    (Theme.of(context).brightness == Brightness.light
                        ? AppColor.white
                        : Colors.transparent),
                borderColor: (Theme.of(context).brightness == Brightness.light
                    ? AppColor.black
                    : AppColor.grey100),
                onPressed: () => onPressed(),
              )
            ],
          ),
        ),
      ),
    );
  }

  void onPressed() {
    UiHelpers.navigateToPage(RoutesManager.confirmDeletionRoute);
  }
}
