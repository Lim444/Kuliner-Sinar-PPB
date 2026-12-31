import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class LabeledField extends StatelessWidget {
  const LabeledField({
    super.key,
    required this.label,
    required this.hint,
    this.controller,
    this.validator,
    this.onChanged,
    this.onSubmitted,
    this.keyboardType,
    this.action = TextInputAction.next,
    this.obscure = false,
    this.trailing,
    this.focusNode,
  });

  final String label;
  final String hint;
  final TextEditingController? controller;
  final FormFieldValidator<String>? validator;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final TextInputType? keyboardType;
  final TextInputAction action;
  final bool obscure;
  final Widget? trailing;
  final FocusNode? focusNode;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: Styles.label),
        const SizedBox(height: 5),
        TextFormField(
          focusNode: focusNode,
          controller: controller,
          validator: validator,
          keyboardType: keyboardType,
          textInputAction: action,
          obscureText: obscure,
          autocorrect: false,
          enableSuggestions: !obscure,
          style: const TextStyle(fontSize: 16, height: 1.3),
          decoration: InputDecoration(hintText: hint, suffixIcon: trailing),
          onChanged: onChanged,
          onFieldSubmitted: onSubmitted,
        ),
      ],
    );
  }
}
