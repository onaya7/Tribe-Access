import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:tribe/core/constants/app_color.dart';

class SearchInputField extends StatelessWidget {
  const SearchInputField({
    super.key,
    this.controller,
    this.currentFocus,
    this.nextFocus,
    this.isPasswordField = false,
    this.hintText,
    this.labelText,
    this.prefixIconPath,
    this.action,
    this.maxlines = 1,
    this.validator,
    this.onChanged,
    this.enabled = true,
    this.obscureText = false,
    this.keyboardType = TextInputType.text,
    this.inputFormatters,
    this.fillColor = Colors.transparent,
    this.onSuffixIconTap,
  });

  final TextEditingController? controller;
  final FocusNode? currentFocus;
  final FocusNode? nextFocus;
  final bool isPasswordField;
  final String? hintText;
  final String? labelText;
  final String? prefixIconPath;
  final TextInputAction? action;
  final int? maxlines;
  final bool? enabled;
  final bool obscureText;
  final TextInputType? keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final Color? fillColor;
  final VoidCallback? onSuffixIconTap;

  final String? Function(String?)? validator;
  final void Function(String)? onChanged;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      enabled: enabled,
      controller: controller,
      maxLines: maxlines,
      textInputAction: action,
      keyboardType: keyboardType,
      inputFormatters: inputFormatters,
      focusNode: currentFocus,
      onTapOutside: (event) => currentFocus?.unfocus(),
      autovalidateMode: AutovalidateMode.onUserInteraction,
      obscureText: obscureText,
      obscuringCharacter: '●',
      decoration: InputDecoration(
        fillColor: fillColor,
        labelText: labelText,
        hintText: hintText,
        hintStyle: const TextStyle(color: Colors.white, fontSize: 14),
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        prefixIcon:
            prefixIconPath != null
                ? Container(
                  width: 16,
                  height: 16,
                  alignment: Alignment.center,
                  margin: const EdgeInsets.fromLTRB(10, 10, 0, 10),
                  child: SvgPicture.asset(
                    prefixIconPath!,
                    width: 16,
                    height: 16,
                    colorFilter: ColorFilter.mode(
                      Theme.of(context).inputDecorationTheme.labelStyle?.color ?? Colors.black,
                      BlendMode.srcIn,
                    ),
                    fit: BoxFit.cover,
                  ),
                )
                : null,
        suffixIcon:
            isPasswordField
                ? GestureDetector(
                  onTap: onSuffixIconTap,
                  child: Icon(obscureText ? Icons.visibility_off_outlined : Icons.visibility_outlined),
                )
                : null,
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: AppColor.gray10.withValues(alpha: 0.5), width: 1.5),
          borderRadius: BorderRadius.circular(100),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.green[300]!, width: 1.5),
          borderRadius: BorderRadius.circular(100),
        ),
        disabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: AppColor.gray10.withValues(alpha: 0.5), width: 1.5),
          borderRadius: BorderRadius.circular(100),
        ),
      ),
      validator: validator,
      onChanged: onChanged,
    );
  }
}
