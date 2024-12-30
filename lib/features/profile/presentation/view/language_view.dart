import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tribe/core/components/custom_appbar.dart';
import 'package:tribe/core/components/custom_ripple.dart';
import 'package:tribe/core/components/custom_scaffold.dart';
import 'package:tribe/core/components/customloading.dart';
import 'package:tribe/core/constants/app_size.dart';
import 'package:tribe/core/helpers/ui_helpers.dart';
import 'package:tribe/core/injections/injection.dart';
import 'package:tribe/core/local_data/local_data_storage.dart';
import 'package:tribe/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:tribe/features/profile/presentation/widget/checkboxrow.dart';
import 'package:tribe/features/profile/presentation/widget/language_bottomsheet.dart';
import 'package:tribe/l10n/l10n.dart';
import 'package:tribe/utils/logger.dart';

class LanguageView extends StatefulWidget {
  const LanguageView({super.key});

  @override
  State<LanguageView> createState() => _LanguageViewState();
}

class _LanguageViewState extends State<LanguageView> {
  late String selectedLanguage;
  List<CheckboxRowModel> details = [];

  final LocalDataStorage localDataStorage = sl<LocalDataStorage>();

  @override
  void initState() {
    super.initState();
    details = [
      CheckboxRowModel(
        title: 'Loading...',
        isChecked: false,
      ),
    ];
    selectedLanguage = '';
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _initializeDetails();
  }

  Future<void> _initializeDetails() async {
    final l10n = context.l10n;
    final user = await localDataStorage.getUserDetails();
    final languagePreference =
        // ignore: use_build_context_synchronously
        context.read<ProfileBloc>().state.user.languagePreference;
    final useSystemlanguage = user.useSystemlanguage ?? false;
    logger.i('useSystemlanguage: $useSystemlanguage');

    setState(() {
      details = [
        CheckboxRowModel(
          title: l10n.usesystemlang,
          isChecked: useSystemlanguage,
        ),
      ];

      selectedLanguage = convertIsoToLang(languagePreference ?? 'en');
      logger.d('Selected Language: $selectedLanguage');
    });
  }

  Future<void> savesysLanguagePreferenceLocally() async {
    final user = await localDataStorage.getUserDetails();
    await localDataStorage.setUserDetails(value: user.copyWith(useSystemlanguage: details[0].isChecked));
    // ignore: use_build_context_synchronously
    context.read<ProfileBloc>().add(const ProfileEvent.getUser());
  }

  Future<void> saveLanguagePreference() async {
    final languagePreference = convertLangtoIso(selectedLanguage);
    context.read<ProfileBloc>().add(
          ProfileEvent.updateLanguagePreference(
            languagePreference: languagePreference,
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
          if (state.status == ProfileStatus.updateLanguagePreferenceError) {
            if (state.errorMessage.startsWith('Please')) {
              UiHelpers.showToast(context, 'error', l10n.internetError);
            } else {
              UiHelpers.showToast(context, 'error', l10n.updateLanguagePreferenceError);
            }
          } else if (state.status == ProfileStatus.updateLanguagePreferenceSuccess) {
            UiHelpers.showToast(context, 'success', l10n.updateLanguagePreferenceSuccess);
            context.read<ProfileBloc>().add(const ProfileEvent.getUser());
          }
        },
        builder: (context, state) {
          if (state.status == ProfileStatus.updateLanguagePreferenceLoading ||
              state.status == ProfileStatus.getUserLoading) {
            return CustomLoading(
              title: l10n.savingYourPreferences,
              subtitile: l10n.pleaseWait,
            );
          }
          return SingleChildScrollView(
            child: Container(
              padding: const EdgeInsets.fromLTRB(15, 20, 15, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.language,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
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
                        onChanged: (bool? value) async {
                          setState(() {
                            details[index].isChecked = value ?? false;
                          });
                          await savesysLanguagePreferenceLocally();
                        },
                      );
                    },
                  ),
                  AppSizes.h(10),
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 300),
                    child: details[0].isChecked ? const SizedBox() : _buildLanguageDropdown(),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Column _buildLanguageDropdown() {
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.selectlang,
          style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
        ),
        AppSizes.h(10),
        CustomRipple(
          color: Colors.transparent,
          onTap: () => LanguageBottomSheet.show(context, (selected) {
            setState(() {
              selectedLanguage = selected;
            });
            saveLanguagePreference();
          }),
          child: Row(
            children: [
              Text(
                selectedLanguage,
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w500,
                    ),
              ),
              AppSizes.w(10),
              Icon(
                Icons.keyboard_arrow_down,
                color: Theme.of(context).iconTheme.color,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// Switch between languages
String convertIsoToLang(String selectedLanguage) {
  switch (selectedLanguage) {
    case 'en':
      return 'English';
    case 'es':
      return 'Spanish';
    case 'fr':
      return 'French';
    case 'ja':
      return 'Japanese';
    case 'pt':
      return 'Portuguese';
    case 'pa':
      return 'Punjabi';
    case 'zh':
      return 'Chinese';
    default:
      return 'English';
  }
}

String convertLangtoIso(String selectedLanguage) {
  switch (selectedLanguage) {
    case 'English':
      return 'en';
    case 'Spanish':
      return 'es';
    case 'French':
      return 'fr';
    case 'Japanese':
      return 'ja';
    case 'Portuguese':
      return 'pt';
    case 'Punjabi':
      return 'pa';
    case 'Chinese':
      return 'zh';
    default:
      return 'en';
  }
}

class CheckboxRowModel {
  CheckboxRowModel({required this.title, required this.isChecked});
  final String title;
  bool isChecked;
}
