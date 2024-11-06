import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tribe/config/navigators/routes_manager.dart';
import 'package:tribe/core/components/custom_appbar.dart';
import 'package:tribe/core/components/custom_button.dart';
import 'package:tribe/core/components/custom_inputfield.dart';
import 'package:tribe/core/components/custom_scaffold.dart';
import 'package:tribe/core/constants/app_color.dart';
import 'package:tribe/core/constants/app_size.dart';
import 'package:tribe/core/helpers/ui_helpers.dart';
import 'package:tribe/features/profile/presentation/bloc/profile_bloc.dart';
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
    context.read<ProfileBloc>().add(
          const ProfileEvent.deleteUser(),
        );
  }

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      appBar: const CustomAppBar(),
      body: BlocConsumer<ProfileBloc, ProfileState>(
        listener: (context, state) {
          if (state.status == ProfileStatus.deleteUserError) {
            UiHelpers.showToast(
                'error', 'Error deleting account. Please try again');
          } else if (state.status == ProfileStatus.deleteUserSuccess) {
            UiHelpers.navigateToPageAndRemoveUntil(
                RoutesManager.onboardingRoute);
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
                    'To confirm, please type ‘Delete’ to permanently delete your account.​',
                    style: Theme.of(context)
                        .textTheme
                        .titleMedium
                        ?.copyWith(fontWeight: FontWeight.w600),
                  ),
                  AppSizes.h(20),
                  CustomInputField(
                    controller: _textController,
                    hintText: '',
                    validator: (value) => Validators.validateField(
                      'Field',
                      value,
                    ),
                    onChanged: (p0) => checkValidity(),
                  ),
                  AppSizes.h(20),
                  CustomButton(
                    text: 'DELETE MY ACCOUNT',
                    textColor: _isFormValid
                        ? (Theme.of(context).brightness == Brightness.light
                            ? AppColor.white
                            : AppColor.black)
                        : (Theme.of(context).brightness == Brightness.light
                            ? AppColor.black
                            : AppColor.white),
                    backgroundColor: _isFormValid
                        ? (Theme.of(context).brightness == Brightness.light
                            ? AppColor.black
                            : AppColor.white)
                        : (Theme.of(context).brightness == Brightness.light
                            ? AppColor.white
                            : Colors.transparent),
                    borderColor: _isFormValid
                        ? (Theme.of(context).brightness == Brightness.light
                            ? AppColor.white
                            : AppColor.black)
                        : (Theme.of(context).brightness == Brightness.light
                            ? AppColor.black
                            : AppColor.grey100),
                    onPressed: _isFormValid ? () => _deleteAccount() : null,
                    isLoading: state.status == ProfileStatus.deleteUserLoading,
                  ),
                  AppSizes.h(20),
                  CustomButton(
                    text: 'CANCEL',
                    textColor: (Theme.of(context).brightness == Brightness.light
                        ? AppColor.black
                        : AppColor.white),
                    backgroundColor:
                        (Theme.of(context).brightness == Brightness.light
                            ? AppColor.white
                            : Colors.transparent),
                    borderColor:
                        (Theme.of(context).brightness == Brightness.light
                            ? AppColor.black
                            : AppColor.grey100),
                    onPressed: () => UiHelpers.popPage(context),
                  )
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
    setState(() {
      _isFormValid = _textController.text == 'Delete';
    });
  }
}
