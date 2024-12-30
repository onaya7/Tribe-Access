import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tribe/core/components/custom_appbar.dart';
import 'package:tribe/core/components/custom_button.dart';
import 'package:tribe/core/components/custom_inputfield.dart';
import 'package:tribe/core/components/custom_scaffold.dart';
import 'package:tribe/core/constants/app_color.dart';
import 'package:tribe/core/constants/app_size.dart';
import 'package:tribe/core/helpers/ui_helpers.dart';
import 'package:tribe/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:tribe/l10n/l10n.dart';
import 'package:tribe/utils/validators.dart';

class VerifyEmailView extends StatefulWidget {
  const VerifyEmailView({super.key});

  @override
  State<VerifyEmailView> createState() => _VerifyEmailViewState();
}

class _VerifyEmailViewState extends State<VerifyEmailView> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _textController = TextEditingController();
  final FocusNode _focusNode = FocusNode();

  late bool _formCompleted;

  @override
  void initState() {
    super.initState();
    _formCompleted = false;
  }

  @override
  void dispose() {
    super.dispose();
    _textController.dispose();
    _focusNode.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return CustomScaffold(
      appBar: const CustomAppBar(),
      body: BlocConsumer<ProfileBloc, ProfileState>(
        listener: (context, state) {
          if (state.status == ProfileStatus.verifyUserEmailError) {
            if (state.errorMessage.startsWith('Please')) {
              UiHelpers.showToast(context, 'error', l10n.internetError);
            } else {
              UiHelpers.showToast(context, 'error', l10n.verifyEmailError);
            }
          } else if (state.status == ProfileStatus.verifyUserEmailSuccess) {
            context.read<ProfileBloc>().add(const ProfileEvent.getUser());
            UiHelpers.popPage(context);
            UiHelpers.popPage(context);
          }
        },
        builder: (context, state) {
          return Container(
            padding: const EdgeInsets.fromLTRB(15, 20, 15, 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.verifyemailaddress,
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                AppSizes.h(4),
                Text(
                  l10n.verifyemailaddressdesc(state.email),
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: AppColor.gray9,
                      ),
                ),
                AppSizes.h(20),
                Expanded(
                  child: Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        CustomInputField(
                          controller: _textController,
                          currentFocus: _focusNode,
                          inputFormatters: [
                            LengthLimitingTextInputFormatter(6),
                          ],
                          labelText: l10n.enter6DigitCode,
                          keyboardType: TextInputType.emailAddress,
                          validator: (value) => Validators.validateField(
                            'Code',
                            value,
                          ),
                          onChanged: (p0) => checkValidity(),
                        )
                      ],
                    ),
                  ),
                ),
                SizedBox(
                  width: double.infinity,
                  child: CustomButton(
                    text: l10n.confirm,
                    textColor: _formCompleted
                        ? (Theme.of(context).brightness == Brightness.light ? AppColor.white : AppColor.black)
                        : (Theme.of(context).brightness == Brightness.light ? AppColor.black : AppColor.gray9),
                    backgroundColor: _formCompleted
                        ? (Theme.of(context).brightness == Brightness.light ? AppColor.black : AppColor.white)
                        : (Theme.of(context).brightness == Brightness.light ? AppColor.gray5 : AppColor.gray12),
                    onPressed: _formCompleted ? () => onPressed() : null,
                    isLoading: state.status == ProfileStatus.verifyUserEmailLoading,
                  ),
                )
              ],
            ),
          );
        },
      ),
    );
  }

  void checkValidity() {
    setState(() {
      _formCompleted =
          _textController.text.isNotEmpty && Validators.validateField('Code', _textController.text) == null;
    });
  }

  void onPressed() {
    context.read<ProfileBloc>().add(ProfileEvent.verifyUserEmail(
          token: _textController.text,
        ));
  }
}
