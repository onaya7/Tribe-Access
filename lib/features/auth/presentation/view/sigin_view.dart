import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:tribe/config/navigators/routes_manager.dart';
import 'package:tribe/config/navigators/routes_names.dart';
import 'package:tribe/core/components/custom_appbar.dart';
import 'package:tribe/core/components/custom_button.dart';
import 'package:tribe/core/components/custom_inputfield.dart';
import 'package:tribe/core/components/custom_scaffold.dart';
import 'package:tribe/core/constants/app_color.dart';
import 'package:tribe/core/helpers/ui_helpers.dart';
import 'package:tribe/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:tribe/features/auth/presentation/widget/pageindicator.dart';
import 'package:tribe/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:tribe/gen/assets.gen.dart';
import 'package:tribe/l10n/l10n.dart';
import 'package:tribe/utils/validators.dart';

class SignInView extends StatefulWidget {
  const SignInView({super.key});

  @override
  State<SignInView> createState() => _SignInViewState();
}

class _SignInViewState extends State<SignInView> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _codeController = TextEditingController();
  final _emailFocusNode = FocusNode();
  final _codeFocusNode = FocusNode();

  bool _emailCompleted = false;
  bool _codeCompleted = false;

  final _pageController = PageController();
  int _position = 0;

  @override
  void dispose() {
    _emailController.dispose();
    _codeController.dispose();
    _emailFocusNode.dispose();
    _codeFocusNode.dispose();
    super.dispose();
  }

  void checkValidity() {
    if (_position == 0) {
      setState(() {
        _emailCompleted = _emailController.text.isNotEmpty && Validators.validateEmail(_emailController.text) == null;
      });
    } else {
      setState(() {
        _codeCompleted = _codeController.text.isNotEmpty;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    final details = <Map<String, String>>[
      {
        'title': l10n.continueWithEmail,
        'description': l10n.signInDescription,
      },
      {
        'title': l10n.enterCode,
        'description': l10n.enterCodeDescription(_emailController.text),
      },
    ];

    return CustomScaffold(
      appBar: CustomAppBar(
        onPressed: () {
          if (_position == 0) {
            Navigator.of(context).pop();
          } else {
            _pageController.previousPage(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
            );
            WidgetsBinding.instance.addPostFrameCallback((_) {
              _emailFocusNode.requestFocus();
            });
          }
        },
      ),
      body: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state.status == AuthStatus.registerError) {
            if (state.errorMessage.startsWith('Please')) {
              UiHelpers.showToast(context, 'error', l10n.internetError);
            } else {
              UiHelpers.showToast(context, 'error', l10n.registerUserError);
            }
          } else if (state.status == AuthStatus.registerSuccess) {
            UiHelpers.showToast(context, 'success', l10n.emailSentSuccess);
            _pageController.nextPage(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
            );
          } else if (state.status == AuthStatus.verifyEmailError) {
            if (state.errorMessage.startsWith('Please')) {
              UiHelpers.showToast(context, 'error', l10n.internetError);
            } else {
              UiHelpers.showToast(context, 'error', l10n.verifyEmailError);
            }
          } else if (state.status == AuthStatus.verifyEmailSuccess) {
            if (state.authModel?.user?.phoneVerified != true) {
              UiHelpers.navigateToPage(context, RoutesName.signUpRoute);
            } else {
              context.read<ProfileBloc>().add(const ProfileEvent.saveUser());
              UiHelpers.navigateToPageAndRemoveUntil(
                context,
                RoutesPath.dashboardRoute,
              );
            }
          }
        },
        builder: (context, state) {
          return Column(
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
                        children: [
                          Expanded(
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
                                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                        color: AppColor.gray9,
                                      ),
                                ),
                                const Gap(24),
                                if (_position == 0)
                                  CustomInputField(
                                    controller: _emailController,
                                    currentFocus: _emailFocusNode,
                                    labelText: l10n.emailAddress,
                                    prefixIconPath: Assets.icons.mail.path,
                                    keyboardType: TextInputType.emailAddress,
                                    validator: (value) => Validators.validateEmail(value),
                                    onChanged: (p0) => checkValidity(),
                                  )
                                else
                                  CustomInputField(
                                    controller: _codeController,
                                    currentFocus: _codeFocusNode,
                                    labelText: l10n.enter6DigitCode,
                                    inputFormatters: [
                                      LengthLimitingTextInputFormatter(6),
                                    ],
                                    validator: (value) => Validators.validateField(
                                      'Code',
                                      value,
                                    ),
                                    onChanged: (p0) => checkValidity(),
                                  ),
                              ],
                            ),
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
                child: SizedBox(
                  width: double.infinity,
                  child: CustomButton(
                    text: _position == 0 ? l10n.next : l10n.submit,
                    textColor: _isNextEnabled()
                        ? (Theme.of(context).brightness == Brightness.light ? AppColor.white : AppColor.black)
                        : (Theme.of(context).brightness == Brightness.light ? AppColor.black : AppColor.gray9),
                    backgroundColor: _isNextEnabled()
                        ? (Theme.of(context).brightness == Brightness.light ? AppColor.black : AppColor.white)
                        : (Theme.of(context).brightness == Brightness.light ? AppColor.gray5 : AppColor.gray12),
                    onPressed: _handleButtonPress,
                    isLoading:
                        state.status == AuthStatus.registerLoading || state.status == AuthStatus.verifyEmailLoading,
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  /// Handle the button press dynamically based on the current page (_position)
  void _handleButtonPress() {
    if (_position == 0) {
      if (_emailCompleted) {
        BlocProvider.of<AuthBloc>(context).add(
          RegisterEvent(email: _emailController.text),
        );
      }
    } else if (_position == 1) {
      if (_codeCompleted) {
        BlocProvider.of<AuthBloc>(context).add(
          VerifyEmailEvent(token: _codeController.text),
        );
      }
    }
  }

  /// Determine if the "Next"/"Submit" button should be enabled based on the current page
  bool _isNextEnabled() {
    return _position == 0 ? _emailCompleted : _codeCompleted;
  }
}
