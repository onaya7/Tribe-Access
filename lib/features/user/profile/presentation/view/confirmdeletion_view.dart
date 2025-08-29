import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tribe/config/navigators/routes_names.dart';
import 'package:tribe/core/components/custom_appbar.dart';
import 'package:tribe/core/components/custom_button.dart';
import 'package:tribe/core/components/custom_inputfield.dart';
import 'package:tribe/core/components/custom_scaffold.dart';
import 'package:tribe/core/constants/app_color.dart';
import 'package:tribe/core/constants/app_size.dart';
import 'package:tribe/core/helpers/ui_helpers.dart';
import 'package:tribe/features/user/profile/presentation/bloc/profile_bloc.dart';
import 'package:tribe/l10n/l10n.dart';
import 'package:tribe/utils/validators.dart';

class ConfirmDeletionView extends StatefulWidget {
  const ConfirmDeletionView({super.key});

  @override
  State<ConfirmDeletionView> createState() => _ConfirmDeletionViewState();
}

class _ConfirmDeletionViewState extends State<ConfirmDeletionView> {
  final TextEditingController _textController = TextEditingController();
  late bool _isFormValid;

  @override
  void initState() {
    super.initState();
    _isFormValid = false;
  }

  @override
  void dispose() {
    super.dispose();
    _textController.dispose();
  }

  void _deleteAccount() {
    context.read<ProfileBloc>().add(const ProfileEvent.deleteUser());
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return CustomScaffold(
      appBar: const CustomAppBar(),
      body: BlocConsumer<ProfileBloc, ProfileState>(
        listener: (context, state) {
          if (state.status == ProfileStatus.deleteUserError) {
            if (state.errorMessage.startsWith('Please')) {
              UiHelpers.showToast(context, 'error', l10n.internetError);
            } else {
              UiHelpers.showToast(context, 'error', l10n.deleteAccountError);
            }
          } else if (state.status == ProfileStatus.deleteUserSuccess) {
            UiHelpers.navigateToPageAndRemoveUntil(context, RoutesName.onboardingRoute);
          }
        },
        builder: (context, state) {
          return SingleChildScrollView(
            child: Container(
              padding: const EdgeInsets.fromLTRB(15, 20, 15, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.toconfirmDelete(l10n.delete),
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
                  ),
                  AppSizes.h(20),
                  CustomInputField(
                    controller: _textController,
                    hintText: '',
                    validator: (value) => Validators.validateField('Field', value),
                    onChanged: (p0) => checkValidity(),
                  ),
                  AppSizes.h(20),
                  SizedBox(
                    width: double.infinity,
                    child: CustomButton(
                      text: l10n.deleteMyAccount,
                      textColor:
                          _isFormValid
                              ? (Theme.of(context).brightness == Brightness.light ? AppColor.white : AppColor.black)
                              : (Theme.of(context).brightness == Brightness.light ? AppColor.black : AppColor.white),
                      backgroundColor:
                          _isFormValid
                              ? (Theme.of(context).brightness == Brightness.light ? AppColor.black : AppColor.white)
                              : (Theme.of(context).brightness == Brightness.light
                                  ? AppColor.white
                                  : Colors.transparent),
                      borderColor:
                          _isFormValid
                              ? (Theme.of(context).brightness == Brightness.light ? AppColor.white : AppColor.black)
                              : (Theme.of(context).brightness == Brightness.light ? AppColor.black : AppColor.grey100),
                      onPressed: _isFormValid ? _deleteAccount : null,
                      isLoading: state.status == ProfileStatus.deleteUserLoading,
                    ),
                  ),
                  AppSizes.h(20),
                  SizedBox(
                    width: double.infinity,
                    child: CustomButton(
                      text: l10n.cancel,
                      textColor: (Theme.of(context).brightness == Brightness.light ? AppColor.black : AppColor.white),
                      backgroundColor:
                          (Theme.of(context).brightness == Brightness.light ? AppColor.white : Colors.transparent),
                      borderColor:
                          (Theme.of(context).brightness == Brightness.light ? AppColor.black : AppColor.grey100),
                      onPressed: () => UiHelpers.popPage(context),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  void onPressed() {}

  void checkValidity() {
    final l10n = context.l10n;
    setState(() {
      _isFormValid = _textController.text == l10n.delete;
    });
  }
}
