import 'package:flutter/material.dart';
import 'package:student_manager/core/extensions/context_extension.dart';

class AppFloatingActionButton extends StatelessWidget {
  const AppFloatingActionButton({
    super.key,
    required this.onTap,
    this.icon = Icons.add,
    this.size = 60,
    this.iconSize = 28,
    this.backgroundColor,
    this.iconColor,
  });

  final VoidCallback onTap;
  final IconData icon;
  final double size;
  final double iconSize;
  final Color? backgroundColor;
  final Color? iconColor;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: size,
        width: size,
        decoration: BoxDecoration(
          color: backgroundColor ?? context.theme.primaryColor,
          shape: BoxShape.circle,
        ),
        child: Icon(
          icon,
          size: iconSize,
          color: iconColor ?? context.color.surface,
        ),
      ),
    );
  }
}