import 'package:flutter/material.dart';

class AppTextField extends StatelessWidget {
  const AppTextField({
    super.key,
    this.controller,
    this.hintText,
    this.labelText,
    this.prefixIcon,
    this.suffixIcon,
    this.keyboardType,
    this.obscureText = false,
    this.validator,
    this.onChanged,
    this.onTap,
    this.readOnly = false,
    this.enabled = true,
    this.textInputAction,
    this.maxLines = 1,
  });

  final TextEditingController? controller;

  final String? hintText;

  final String? labelText;

  final IconData? prefixIcon;

  final Widget? suffixIcon;

  final TextInputType? keyboardType;

  final bool obscureText;

  final String? Function(String?)? validator;

  final Function(String)? onChanged;

  final VoidCallback? onTap;

  final bool readOnly;

  final bool enabled;

  final TextInputAction? textInputAction;

  final int maxLines;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      obscureText: obscureText,
      validator: validator,
      readOnly: readOnly,
      enabled: enabled,
      onChanged: onChanged,
      onTap: onTap,
      textInputAction: textInputAction,
      maxLines: maxLines,
      style: theme.textTheme.bodyLarge,
      decoration: InputDecoration(
        hintText: hintText,
        labelText: labelText,
        prefixIcon:
            prefixIcon != null ? Icon(prefixIcon,) : null,
        suffixIcon: suffixIcon,
      ),
    );
  }
}