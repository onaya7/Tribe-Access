import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:tribe/config/navigators/navigators.dart';
import 'package:tribe/core/components/custom_appbar.dart';
import 'package:tribe/core/components/custom_button.dart';
import 'package:tribe/core/components/custom_circularavatar.dart';
import 'package:tribe/core/components/custom_imagepicker.dart';
import 'package:tribe/core/components/custom_inputfield.dart';
import 'package:tribe/core/components/custom_inputfield_label.dart';
import 'package:tribe/core/components/custom_scaffold.dart';
import 'package:tribe/core/components/customloading.dart';
import 'package:tribe/core/constants/app_color.dart';
import 'package:tribe/core/constants/app_size.dart';
import 'package:tribe/core/helpers/ui_helpers.dart';
import 'package:tribe/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:tribe/features/profile/presentation/widget/profilebtn.dart';
import 'package:tribe/gen/assets.gen.dart';
import 'package:tribe/utils/validators.dart';

import '../../../../utils/logger.dart';

class EditProfileView extends StatefulWidget {
  const EditProfileView({super.key});

  @override
  State<EditProfileView> createState() => _EditProfileViewState();
}

class _EditProfileViewState extends State<EditProfileView> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _bioController = TextEditingController();
  final TextEditingController _birthdayController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final FocusNode _fullNameFocusNode = FocusNode();
  final FocusNode _bioFocusNode = FocusNode();
  final FocusNode _birthdayFocusNode = FocusNode();
  final FocusNode _emailFocusNode = FocusNode();
  final FocusNode _phoneFocusNode = FocusNode();
  late File _imageUrl;
  late bool _isFormValid;

  @override
  void initState() {
    super.initState();
    final user = context.read<ProfileBloc>().state.user;
    _imageUrl = File('');
    _isFormValid = true;
    _fullNameController.text = user.name ?? '';
    _bioController.text = user.bio ?? '';
    _birthdayController.text = formatDate(user.dateOfBirth ?? DateTime.now());
    _emailController.text = user.email ?? '';
    _phoneController.text = user.phone ?? '';
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final user = context.watch<ProfileBloc>().state.user;
    // _imageUrl = File('');
    // _isFormValid = true;
    // _fullNameController.text = user.name ?? '';
    // _bioController.text = user.bio ?? '';
    // _birthdayController.text = formatDate(user.dateOfBirth ?? DateTime.now());
    _emailController.text = user.email ?? '';
    _phoneController.text = user.phone ?? '';
  }

  String formatDate(DateTime date) {
    final formattedDate = DateFormat('MM/dd/yyyy').format(date);
    return formattedDate;
  }

  @override
  void dispose() {
    super.dispose();
    _fullNameController.dispose();
    _bioController.dispose();
    _birthdayController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _fullNameFocusNode.dispose();
    _bioFocusNode.dispose();
    _birthdayFocusNode.dispose();
    _emailFocusNode.dispose();
    _phoneFocusNode.dispose();
  }

  void _updateUserPhoto() {
    context.read<ProfileBloc>().add(
          ProfileEvent.updateUserPhoto(
            photoUrl: _imageUrl,
          ),
        );
  }

  void _removeUserPhoto() {
    context.read<ProfileBloc>().add(
          const ProfileEvent.deletePhoto(),
        );
  }

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      appBar: const CustomAppBar(),
      body: BlocConsumer<ProfileBloc, ProfileState>(
        listener: (context, state) {
          if (state.status == ProfileStatus.updateUserPhotoError) {
            UiHelpers.showToast(
                'error', 'Error updating user photo, please try again');
          } else if (state.status == ProfileStatus.updateUserPhotoSuccess) {
            // UiHelpers.showToast('success', 'User photo updated successfully');
            context.read<ProfileBloc>().add(const ProfileEvent.getUser());
          } else if (state.status == ProfileStatus.deletePhotoError) {
            UiHelpers.showToast(
                'error', 'Error deleting user photo, please try again');
          } else if (state.status == ProfileStatus.deletePhotoSuccess) {
            // UiHelpers.showToast('success', 'User photo deleted successfully');
            context.read<ProfileBloc>().add(const ProfileEvent.getUser());
          } else if (state.status == ProfileStatus.updateUserError) {
            UiHelpers.showToast(
                'error', 'Error updating user, please try again');
          } else if (state.status == ProfileStatus.updateUserSuccess) {
            UiHelpers.showToast('success', 'User updated successfully');
            context.read<ProfileBloc>().add(const ProfileEvent.getUser());
          }
        },
        builder: (context, state) {
          if (state.status == ProfileStatus.updateUserLoading) {
            return const CustomLoading(
              title: 'Saving Changes',
            );
          }
          return SingleChildScrollView(
            child: Container(
              padding: const EdgeInsets.fromLTRB(15, 20, 15, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Profile Picture',
                    style: Theme.of(context)
                        .textTheme
                        .titleMedium
                        ?.copyWith(fontWeight: FontWeight.w700),
                  ),
                  AppSizes.h(20),
                  Row(
                    children: [
                      CustomCircularAvatar(
                        imageUrl: state.user.picture ?? '',
                        isLoading: state.status ==
                                ProfileStatus.updateUserPhotoLoading ||
                            state.status == ProfileStatus.deletePhotoLoading,
                      ),
                      AppSizes.w(26),
                      Expanded(
                        child: Column(
                          children: [
                            AnimatedSwitcher(
                              duration: const Duration(milliseconds: 300),
                              child: state.user.picture != null
                                  ? Column(
                                      children: [
                                        ProfileBtn(
                                          title: 'Remove Photo',
                                          width: AppSizes.screenWidth(context),
                                          onTap: () => _removeUserPhoto(),
                                        ),
                                        AppSizes.h(10),
                                        ProfileBtn(
                                          title: 'Change Photo',
                                          width: AppSizes.screenWidth(context),
                                          onTap: () =>
                                              CustomImagePicker().showOptions(
                                            context,
                                            (File pickedImage) {
                                              setState(() {
                                                _imageUrl = pickedImage;
                                              });
                                              _updateUserPhoto();
                                            },
                                          ),
                                        ),
                                      ],
                                    )
                                  : ProfileBtn(
                                      title: 'Upload a Photo',
                                      width: AppSizes.screenWidth(context),
                                      onTap: () =>
                                          CustomImagePicker().showOptions(
                                        context,
                                        (File pickedImage) {
                                          setState(() {
                                            _imageUrl = pickedImage;
                                            logger.i(pickedImage);
                                          });
                                          _updateUserPhoto();
                                        },
                                      ),
                                    ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  AppSizes.h(40),
                  Form(
                      key: _formKey,
                      child: Column(
                        children: [
                          const CustomInputFieldLabel(
                            label: 'Full Name',
                          ),
                          AppSizes.h(10),
                          CustomInputField(
                            controller: _fullNameController,
                            currentFocus: _fullNameFocusNode,
                            hintText: 'Full Name',
                            validator: (value) => Validators.validateField(
                              'Full Name',
                              value,
                            ),
                            onChanged: (p0) => checkValidity(),
                          ),
                          AppSizes.h(20),
                          const CustomInputFieldLabel(
                            label: 'Bio',
                          ),
                          AppSizes.h(10),
                          CustomInputField(
                            controller: _bioController,
                            currentFocus: _bioFocusNode,
                            inputFormatters: [
                              LengthLimitingTextInputFormatter(250),
                            ],
                            hintText: 'Bio',
                            validator: (value) => Validators.validateField(
                              'Bio',
                              value,
                            ),
                            onChanged: (p0) => checkValidity(),
                            maxlines: 3,
                          ),
                          AppSizes.h(20),
                          const CustomInputFieldLabel(
                            label: 'Birthday',
                          ),
                          AppSizes.h(10),
                          GestureDetector(
                            onTap: () async {
                              final date = await UiHelpers.datePicker(context);
                              if (date != null) {
                                final formattedDate =
                                    DateFormat('MM/dd/yyyy').format(date);
                                _birthdayController.text = formattedDate;
                                checkValidity();
                              } else {}
                            },
                            child: CustomInputField(
                              prefixIconPath: Assets.icons.calendar.path,
                              enabled: false,
                              hintText: '10/10/1990',
                              controller: _birthdayController,
                              currentFocus: _birthdayFocusNode,
                              keyboardType: TextInputType.datetime,
                              validator: (value) => Validators.validateField(
                                'Birthday',
                                value,
                              ),
                              onChanged: (p0) => checkValidity(),
                            ),
                          ),
                          AppSizes.h(20),
                          CustomInputFieldLabel(
                            label: 'Email',
                            content: 'change',
                            onTap: () => UiHelpers.navigateToPage(
                                RoutesManager.updateEmailRoute),
                          ),
                          AppSizes.h(10),
                          CustomInputField(
                            controller: _emailController,
                            currentFocus: _emailFocusNode,
                            enabled: false,
                            hintText: 'Email',
                            validator: (value) =>
                                Validators.validateEmail(value),
                            onChanged: (p0) => checkValidity(),
                          ),
                          AppSizes.h(20),
                          CustomInputFieldLabel(
                            label: 'Phone Number',
                            content: 'change',
                            onTap: () => UiHelpers.navigateToPage(
                              RoutesManager.updatePhoneRoute,
                            ),
                          ),
                          AppSizes.h(10),
                          CustomInputField(
                            controller: _phoneController,
                            currentFocus: _phoneFocusNode,
                            enabled: false,
                            hintText: 'Phone Number',
                            validator: (value) => Validators.validateField(
                              'Phone Number',
                              value,
                            ),
                            onChanged: (p0) => checkValidity(),
                          ),
                        ],
                      )),
                  AppSizes.h(40),
                  CustomButton(
                    text: 'Save Changes',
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
                    onPressed: _isFormValid ? () => onPressed() : null,
                    isLoading: state.status == ProfileStatus.updateUserLoading,
                  )
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  void checkValidity() {
    setState(() {
      _isFormValid = _fullNameController.text.isNotEmpty &&
          _emailController.text.isNotEmpty &&
          _phoneController.text.isNotEmpty &&
          _birthdayController.text.isNotEmpty &&
          Validators.validateEmail(_emailController.text) == null;
    });
  }

  void onPressed() {
    context.read<ProfileBloc>().add(
          ProfileEvent.updateUser(
            name: _fullNameController.text,
            bio: _bioController.text,
            dateOfBirth: _birthdayController.text,
          ),
        );
  }
}
