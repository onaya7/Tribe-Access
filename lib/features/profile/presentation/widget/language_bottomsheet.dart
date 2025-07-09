import 'package:flutter/material.dart';
import 'package:tribe/core/components/custom_button.dart';
import 'package:tribe/core/constants/app_color.dart';
import 'package:tribe/core/constants/app_size.dart';
import 'package:tribe/features/profile/presentation/widget/langcheckboxrow.dart';
import 'package:tribe/l10n/l10n.dart';

class LanguageBottomSheet {
  const LanguageBottomSheet._();

  static void show(BuildContext context, void Function(String) onSave) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (BuildContext context) {
        return SingleChildScrollView(child: BottomSheet(onSave: onSave));
      },
    );
  }
}

class BottomSheet extends StatefulWidget {
  const BottomSheet({required this.onSave, super.key});
  final void Function(String) onSave;

  @override
  State<BottomSheet> createState() => _BottomSheetState();
}

class _BottomSheetState extends State<BottomSheet> {
  late List<LangModel>? details;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // final l10n = context.l10n;
    details = [
      LangModel(
        title: 'English',
        isChecked: true,
      ),
      LangModel(
        title: 'Spanish',
        isChecked: false,
      ),
      LangModel(
        title: 'French',
        isChecked: false,
      ),
      LangModel(
        title: 'Japanese',
        isChecked: false,
      ),
      LangModel(
        title: 'Portuguese',
        isChecked: false,
      ),
      LangModel(
        title: 'Punjabi',
        isChecked: false,
      ),
      LangModel(
        title: 'Chinese',
        isChecked: false,
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 30, 20, 25),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      child: Column(
        children: [
          ListView.separated(
            padding: EdgeInsets.zero,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: details?.length ?? 0,
            separatorBuilder: (context, index) => AppSizes.h(10),
            itemBuilder: (context, index) {
              return LangCheckboxRow(
                title: details?[index].title ?? '',
                isChecked: details?[index].isChecked ?? false,
                onChanged: (bool? value) {
                  setState(() {
                    for (final item in details ?? []) {
                      item.isChecked = false;
                    }
                    details?[index].isChecked = value ?? false;
                  });
                },
                // title: details[index]['title'] as String,
                // isChecked: details[index]['checked'] as bool,
                // onChanged: (bool? value) {
                //   setState(() {
                //     for (final item in details) {
                //       item['checked'] = false;
                //     }
                //     details[index]['checked'] = value;
                //   });
                // },
              );
            },
          ),
          AppSizes.h(20),
          SizedBox(
            width: double.infinity,
            child: CustomButton(
              text: l10n.savechanges,
              textColor: AppColor.white,
              backgroundColor: AppColor.black,
              onPressed: () => onSaveChanges(),
            ),
          ),
        ],
      ),
    );
  }

  void onSaveChanges() {
    final selectedLanguage = details?.firstWhere(
      (element) => element.isChecked,
      orElse: () => LangModel(title: 'English', isChecked: false),
    );
    widget.onSave(selectedLanguage?.title ?? '');
    Navigator.pop(context);
  }
}

// final selected = details?.firstWhere((item) => item.isChecked);
//   if (selected != null) {
//     widget.onSave(selected.title);
//   }
//   Navigator.pop(context);
class LangModel {
  LangModel({
    required this.title,
    required this.isChecked,
  });
  String title;
  bool isChecked;
}
