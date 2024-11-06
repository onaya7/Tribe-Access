import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:intl/intl.dart';
import 'package:tribe/config/navigators/routes_manager.dart';
import 'package:tribe/core/components/custom_appbar.dart';
import 'package:tribe/core/components/custom_button.dart';
import 'package:tribe/core/components/custom_inputfield.dart';
import 'package:tribe/core/components/custom_scaffold.dart';
import 'package:tribe/core/constants/app_color.dart';
import 'package:tribe/core/helpers/ui_helpers.dart';
import 'package:tribe/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:tribe/features/auth/presentation/widget/pageindicator.dart';
import 'package:tribe/gen/assets.gen.dart';
import 'package:tribe/l10n/l10n.dart';
import 'package:tribe/utils/validators.dart';

class SignUpView extends StatefulWidget {
  const SignUpView({super.key});

  @override
  State<SignUpView> createState() => _SignUpViewState();
}

class _SignUpViewState extends State<SignUpView> {
  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _codeController = TextEditingController();
  final TextEditingController _birthdayController = TextEditingController();
  final TextEditingController _aboutController = TextEditingController();
  final _fullNameFocusNode = FocusNode();
  final _phoneFocusNode = FocusNode();
  final _codeFocusNode = FocusNode();
  final _birthdayFocusNode = FocusNode();
  final _aboutFocusNode = FocusNode();

  bool _fullNameCompleted = false;
  bool _phoneCompleted = false;
  bool _codeCompleted = false;
  bool _birthdayCompleted = false;
  bool _aboutCompleted = false;

  final _pageController = PageController();
  int _position = 0;

  @override
  void dispose() {
    _fullNameController.dispose();
    _phoneController.dispose();
    _codeController.dispose();
    _birthdayController.dispose();
    _aboutController.dispose();
    _fullNameFocusNode.dispose();
    _phoneFocusNode.dispose();
    _codeFocusNode.dispose();
    _birthdayFocusNode.dispose();
    _aboutFocusNode.dispose();
    super.dispose();
  }

  void checkValidity() {
    final l10n = context.l10n;
    setState(() {
      _fullNameCompleted = _fullNameController.text.isNotEmpty &&
          Validators.validateField(l10n.fullName, _fullNameController.text) ==
              null;
      _phoneCompleted = _phoneController.text.isNotEmpty &&
          Validators.validateField(
                  l10n.phoneNumberHint, _phoneController.text) ==
              null;
      _codeCompleted = _codeController.text.isNotEmpty &&
          Validators.validateField(
                  l10n.enter6DigitCode, _codeController.text) ==
              null;
      _birthdayCompleted = _birthdayController.text.isNotEmpty &&
          Validators.validateField(l10n.birthday, _birthdayController.text) ==
              null;
      _aboutCompleted = _aboutController.text.isNotEmpty &&
          Validators.validateField(l10n.about, _aboutController.text) == null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    final details = <Map<String, String>>[
      {
        'title': l10n.fullNameHint,
        'description': l10n.fullNameDesc,
      },
      {
        'title': l10n.phoneNumberHint,
        'description': l10n.phoneNumberDesc,
      },
      {
        'title': l10n.enterCode,
        'description': l10n.enterCodePhoneDesc(_phoneController.text),
      },
      {
        'title': l10n.birthdayHint,
        'description': l10n.birthdayDesc,
      },
      {
        'title': l10n.aboutHint,
        'description': l10n.aboutDesc,
      },
    ];

    return CustomScaffold(
      appBar: CustomAppBar(
        onPressed: () {
          if (_position == 0) {
            Navigator.of(context).pop();
          } else {
            final previousIndex = _position - 1;
            _pageController
                .previousPage(
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeInOut,
            )
                .then((_) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                focusFieldBasedOnPosition(previousIndex);
              });
            });
            setState(() {
              _position = previousIndex;
            });
          }
        },
      ),
      body: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state.status == AuthStatus.updateUserPhoneError) {
            UiHelpers.showToast('error', l10n.toastPhoneError);
          } else if (state.status == AuthStatus.updateUserPhoneSuccess) {
            _pageController.nextPage(
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeInOut,
            );
          } else if (state.status == AuthStatus.verifyPhoneError) {
            UiHelpers.showToast('error', l10n.verifyPhoneError);
          } else if (state.status == AuthStatus.verifyPhoneSuccess) {
            _pageController.nextPage(
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeInOut,
            );
          } else if (state.status == AuthStatus.saveUserSuccess) {
            UiHelpers.navigateToPage(RoutesManager.topicRoute);
          }
        },
        builder: (context, state) {
          return SafeArea(
            child: Column(
              children: <Widget>[
                Expanded(
                  child: PageView.builder(
                    physics: const NeverScrollableScrollPhysics(),
                    controller: _pageController,
                    itemCount: details.length,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.fromLTRB(15, 20, 15, 20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              details[index]['title']!,
                              style: Theme.of(context).textTheme.headlineMedium,
                            ),
                            const Gap(4),
                            Text(
                              details[index]['description']!,
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium
                                  ?.copyWith(color: AppColor.gray9),
                            ),
                            const Gap(24),
                            if (_position == 0)
                              CustomInputField(
                                controller: _fullNameController,
                                currentFocus: _fullNameFocusNode,
                                labelText: l10n.fullName,
                                keyboardType: TextInputType.emailAddress,
                                validator: (value) => Validators.validateField(
                                  l10n.fullName,
                                  value,
                                ),
                                onChanged: (p0) => checkValidity(),
                              )
                            else if (_position == 1)
                              CustomInputField(
                                controller: _phoneController,
                                currentFocus: _phoneFocusNode,
                                inputFormatters: [
                                  LengthLimitingTextInputFormatter(14),
                                ],
                                labelText: l10n.phoneNumberHint,
                                prefixIconPath: Assets.icons.phone.path,
                                keyboardType: TextInputType.phone,
                                validator: (value) => Validators.validateField(
                                  l10n.phoneNumberHint,
                                  value,
                                ),
                                onChanged: (p0) => checkValidity(),
                              )
                            else if (_position == 2)
                              CustomInputField(
                                controller: _codeController,
                                currentFocus: _codeFocusNode,
                                inputFormatters: [
                                  LengthLimitingTextInputFormatter(6),
                                ],
                                labelText: l10n.enter6DigitCode,
                                validator: (value) => Validators.validateField(
                                  value,
                                  'Code',
                                ),
                                onChanged: (p0) => checkValidity(),
                              )
                            else if (_position == 3)
                              GestureDetector(
                                onTap: () async {
                                  final date =
                                      await UiHelpers.datePicker(context);
                                  if (date != null) {
                                    final formattedDate =
                                        DateFormat('MM/dd/yyyy').format(date);
                                    _birthdayController.text = formattedDate;
                                    checkValidity();
                                  }
                                },
                                child: CustomInputField(
                                  prefixIconPath: Assets.icons.calendar.path,
                                  enabled: false,
                                  controller: _birthdayController,
                                  currentFocus: _birthdayFocusNode,
                                  labelText: l10n.birthday,
                                  keyboardType: TextInputType.datetime,
                                  validator: (value) =>
                                      Validators.validateField(
                                    l10n.birthday,
                                    value,
                                  ),
                                  onChanged: (p0) => checkValidity(),
                                ),
                              )
                            else if (_position == 4)
                              CustomInputField(
                                controller: _aboutController,
                                currentFocus: _aboutFocusNode,
                                labelText: l10n.about,
                                validator: (value) => Validators.validateField(
                                  l10n.about,
                                  value,
                                ),
                                onChanged: (p0) => checkValidity(),
                              ),
                          ],
                        ),
                      );
                    },
                    onPageChanged: (index) {
                      setState(() {
                        _position = index;
                      });
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(15, 0, 15, 0),
                  child: PageIndicator(
                    itemCount: details.length,
                    currentIndex: _position,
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
                    text: _position == details.length - 1
                        ? l10n.submit
                        : l10n.next,
                    textColor: _isNextEnabled()
                        ? (Theme.of(context).brightness == Brightness.light
                            ? AppColor.white
                            : AppColor.black)
                        : (Theme.of(context).brightness == Brightness.light
                            ? AppColor.black
                            : AppColor.gray9),
                    backgroundColor: _isNextEnabled()
                        ? (Theme.of(context).brightness == Brightness.light
                            ? AppColor.black
                            : AppColor.white)
                        : (Theme.of(context).brightness == Brightness.light
                            ? AppColor.gray5
                            : AppColor.gray12),
                    onPressed: _handleButtonPress,
                    isLoading:
                        state.status == AuthStatus.updateUserPhoneLoading ||
                            state.status == AuthStatus.verifyPhoneLoading ||
                            state.status == AuthStatus.updateUserLoading,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  /// Handle the button press dynamically based on the current page (_position)
  void _handleButtonPress() {
    switch (_position) {
      case 0:
        if (_fullNameCompleted) {
          _pageController.nextPage(
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeInOut,
          );
        }
      case 1:
        if (_phoneCompleted) {
          BlocProvider.of<AuthBloc>(context).add(
            UpdateUserPhoneEvent(phone: _phoneController.text),
          );
        }
      case 2:
        if (_codeCompleted) {
          BlocProvider.of<AuthBloc>(context).add(
            VerifyPhoneEvent(token: _codeController.text),
          );
        }
      case 3:
        if (_birthdayCompleted) {
          _pageController.nextPage(
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeInOut,
          );
        }
      case 4:
        if (_aboutCompleted) {
          BlocProvider.of<AuthBloc>(context).add(
            SaveUserEvent(
              name: _fullNameController.text,
              dateOfBirth: _birthdayController.text,
              bio: _aboutController.text,
            ),
          );
        }
    }
  }

  bool _isNextEnabled() {
    switch (_position) {
      case 0:
        return _fullNameCompleted;
      case 1:
        return _phoneCompleted;
      case 2:
        return _codeCompleted;
      case 3:
        return _birthdayCompleted;
      case 4:
        return _aboutCompleted;
      default:
        return false;
    }
  }

  void focusFieldBasedOnPosition(int index) {
    switch (index) {
      case 0:
        WidgetsBinding.instance
            .addPostFrameCallback((_) => _fullNameFocusNode.requestFocus());
      case 1:
        WidgetsBinding.instance
            .addPostFrameCallback((_) => _phoneFocusNode.requestFocus());
      case 2:
        WidgetsBinding.instance
            .addPostFrameCallback((_) => _codeFocusNode.requestFocus());
      case 3:
        WidgetsBinding.instance
            .addPostFrameCallback((_) => _birthdayFocusNode.requestFocus());
      case 4:
        WidgetsBinding.instance
            .addPostFrameCallback((_) => _aboutFocusNode.requestFocus());
    }
  }
}
