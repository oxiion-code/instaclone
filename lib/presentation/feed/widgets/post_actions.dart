import 'package:flutter/material.dart';

class ActionButton extends StatelessWidget {
  final IconData? icon;
  final String? imagePath;
  final Color? color;
  final VoidCallback onTap;

  const ActionButton({
    super.key,
    this.icon,
    this.imagePath,
    required this.onTap,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final effectiveColor =
        color ?? (isDark ? Colors.white : Colors.black);

    return GestureDetector(
      onTap: onTap,
      child: icon != null
          ? Icon(icon, size: 26, color: effectiveColor)
          : Image.asset(
        imagePath!,
        width: 26,
        height: 26,
        color: effectiveColor, // auto black/white
      ),
    );
  }
}