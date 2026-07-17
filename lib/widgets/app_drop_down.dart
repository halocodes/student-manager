import 'package:flutter/material.dart';
import 'package:student_manager/core/extensions/context_extension.dart';

class AppDropdown<T> extends StatelessWidget {
  const AppDropdown({
    super.key,
    required this.items,
    required this.onChanged,
    this.value,
    this.labelText,
    this.hintText,
    this.validator,
    this.prefixIcon
  });

  final List<DropdownMenuItem<T>> items;
  final T? value;
  final ValueChanged<T?> onChanged;
  final String? labelText;
  final String? hintText;

  final String? Function(T?)? validator;

  final Widget? prefixIcon;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
         if (labelText != null) ...[
      Padding(
        padding: const EdgeInsets.only(left: 6),
        child: Text(
          labelText!,
          style: context.textTheme.bodyMedium?.copyWith(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: context.color.onSurface,
          ),
        ),
      ),
         ],
        const SizedBox(height: 8),
        DropdownButtonFormField<T>(
          initialValue: value,
          items: items,
          onChanged: onChanged,
          validator: validator,
          decoration: InputDecoration(
            // labelText: labelText,
            hintText: hintText,
            prefixIcon: prefixIcon,
          ),
        ),
      ],
    );
  }
}