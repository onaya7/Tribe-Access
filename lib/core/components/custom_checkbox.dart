import 'package:flutter/material.dart';

class CustomCheckbox extends StatefulWidget {
  const CustomCheckbox({
    required this.value,
    required this.onChanged,
    super.key,
  });
  final bool value;
  final ValueChanged<bool?> onChanged;

  @override
  CustomCheckboxState createState() => CustomCheckboxState();
}

class CustomCheckboxState extends State<CustomCheckbox> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        widget.onChanged(!widget.value);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 20,
        height: 20,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(2),
          shape: BoxShape.rectangle,
          border: Border.all(
              color: widget.value
                  ? (Theme.of(context).brightness == Brightness.dark
                      ? Colors.black
                      : Colors.white)
                  : (Theme.of(context).brightness == Brightness.dark
                      ? Colors.white
                      : Colors.black),
              width: 1),
          color: widget.value
              ? Theme.of(context).brightness == Brightness.dark
                  ? Colors.white
                  : Colors.black
              : Colors.transparent,
        ),
        child: widget.value
            ? Icon(
                Icons.check,
                size: 16,
                color: Theme.of(context).brightness == Brightness.dark
                    ? Colors.black
                    : Colors.white,
              )
            : null,
      ),
    );
  }
}
