import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:tribe/core/components/custom_button.dart';
import 'package:tribe/core/components/custom_inputfield.dart';
import 'package:tribe/core/components/custom_inputfield_label.dart';
import 'package:tribe/core/constants/app_size.dart';
import 'package:tribe/core/extensions/textfield_extention.dart';
import 'package:tribe/utils/validators.dart';

class CreateTicketBottomSheet extends StatefulWidget {
  const CreateTicketBottomSheet({super.key});

  @override
  State<CreateTicketBottomSheet> createState() => _CreateTicketBottomSheetState();
}

class _CreateTicketBottomSheetState extends State<CreateTicketBottomSheet> {
  final TextEditingController _ticketNameController = TextEditingController();
  final TextEditingController _ticketPriceController = TextEditingController();
  final TextEditingController _quantityController = TextEditingController();
  final TextEditingController _limitController = TextEditingController();
  final FocusNode _ticketNameFocusNode = FocusNode();
  final FocusNode _ticketPriceFocusNode = FocusNode();
  final FocusNode _quantityFocusNode = FocusNode();
  final FocusNode _limitFocusNode = FocusNode();
  late bool _isFormValid;

  @override
  void initState() {
    super.initState();
    _isFormValid = false;
  }

  @override
  void dispose() {
    super.dispose();
    _ticketNameController.dispose();
    _ticketPriceController.dispose();
    _quantityController.dispose();
    _limitController.dispose();
    _ticketNameFocusNode.dispose();
    _ticketPriceFocusNode.dispose();
    _quantityFocusNode.dispose();
    _limitFocusNode.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const CustomInputFieldLabel(label: 'Ticket Name*'),
        AppSizes.h(8),
        CustomInputField(
          controller: _ticketNameController,
          currentFocus: _ticketNameFocusNode,
          hintText: 'Enter Ticket Name',
          action: TextInputAction.next,
          nextFocus: _ticketPriceFocusNode,
          validator: (p0) => Validators.validateField('Ticket Name', p0),
          onChanged: (p0) => checkValidity(),
        ),
        AppSizes.h(16),
        const CustomInputFieldLabel(label: 'Ticket Price'),
        AppSizes.h(8),
        CustomInputField(
          controller: _ticketPriceController,
          currentFocus: _ticketPriceFocusNode,
          hintText: 'Enter Ticket Price',
          nextFocus: _quantityFocusNode,
          keyboardType: TextInputType.number,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly, CurrencyInputFormatter()],
          validator: (p0) => Validators.validateField('Ticket Price', p0),
          onChanged: (p0) => checkValidity(),
        ),
        AppSizes.h(16),
        const CustomInputFieldLabel(label: 'Quantity Available'),
        AppSizes.h(8),
        CustomInputField(
          controller: _quantityController,
          currentFocus: _quantityFocusNode,
          hintText: 'Enter total number of tickets available',
          nextFocus: _limitFocusNode,
          keyboardType: TextInputType.number,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          validator: (p0) => Validators.validateField('Quantity', p0),
          onChanged: (p0) => checkValidity(),
        ),
        AppSizes.h(16),
        const CustomInputFieldLabel(label: 'Limit per Buyer'),
        AppSizes.h(8),
        CustomInputField(
          controller: _limitController,
          currentFocus: _limitFocusNode,
          hintText: 'Enter a purchase limit per buyer',
          keyboardType: TextInputType.number,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          validator: (p0) => Validators.validateField('Limit', p0),
          onChanged: (p0) => checkValidity(),
        ),

        AppSizes.h(24),
        SizedBox(
          width: double.infinity,
          child: CustomButton(text: 'Save Ticket', disabled: !_isFormValid, onPressed: _onNextPressed),
        ),
        
      ],
    );
  }

  void checkValidity() {
    setState(() {
      _isFormValid =
          _ticketNameController.text.isNotEmpty &&
          _ticketPriceController.text.isNotEmpty &&
          _quantityController.text.isNotEmpty &&
          _limitController.text.isNotEmpty;
    });
  }

  void _onNextPressed() {}
}
