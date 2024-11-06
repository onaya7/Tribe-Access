import 'package:flutter/material.dart';

class LangCheckbox extends StatefulWidget {
  const LangCheckbox({
    required this.value,
    required this.onChanged,
    super.key,
  });
  final bool value;
  final ValueChanged<bool?> onChanged;

  @override
  LangCheckboxState createState() => LangCheckboxState();
}

class LangCheckboxState extends State<LangCheckbox> {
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
            color: widget.value ? Colors.black : Colors.grey,
            width: 1.5,
          ),
          color: widget.value ? Colors.black : Colors.transparent,
        ),
        child: widget.value
            ? const Icon(
                Icons.check,
                size: 16,
                color: Colors.white,
              )
            : null,
      ),
    );
  }
}
