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
                style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
              ),
              AppSizes.h(20),
              Text(
                l10n.accountDeletionHeader1,
                style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w500),
              ),
              AppSizes.h(20),
              Text(
                l10n.accountDeletionDetails,
                style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w500),
              ),
              AppSizes.h(20),
              Text(
                l10n.accountDeletionHeader2,
                style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w500),
              ),
              AppSizes.h(20),
              Text(
                l10n.accountDeletionDetails2,
                style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w500),
              ),
              AppSizes.h(20),
              Text(
                l10n.accountDeletionHeader3,
                style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
              ),
              AppSizes.h(20),
              SizedBox(
                width: double.infinity,
                child: CustomButton(
                  text: l10n.continuebtn,
                  textColor: (Theme.of(context).brightness == Brightness.light ? AppColor.black : AppColor.white),
                  backgroundColor:
                      (Theme.of(context).brightness == Brightness.light ? AppColor.white : Colors.transparent),
                  borderColor: (Theme.of(context).brightness == Brightness.light ? AppColor.black : AppColor.grey100),
                  onPressed: () => onPressed(),
                ),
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
