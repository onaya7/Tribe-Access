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
  late List<Map<String, dynamic>> details;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // final l10n = context.l10n;
    details = [
      {
        'title': 'English',
        'checked': false,
      },
      {
        'title': 'Spanish',
        'checked': false,
      },
      {
        'title': 'French',
        'checked': false,
      },
      {
        'title': 'Japanese',
        'checked': false,
      },
      {
        'title': 'Portuguese',
        'checked': false,
      },
      {
        'title': 'Punjabi',
        'checked': false,
      },
      {
        'title': 'Chinese',
        'checked': false,
      },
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
            itemCount: details.length,
            separatorBuilder: (context, index) => AppSizes.h(10),
            itemBuilder: (context, index) {
              return LangCheckboxRow(
                title: details[index]['title'] as String,
                isChecked: details[index]['checked'] as bool,
                onChanged: (bool? value) {
                  setState(() {
                    for (final item in details) {
                      item['checked'] = false;
                    }
                    details[index]['checked'] = value;
                  });
                },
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
    // Find the selected language
    final selected = details.firstWhere((item) => item['checked'] == true);
    widget.onSave(selected['title'] as String);
    Navigator.pop(context);
  }
}
