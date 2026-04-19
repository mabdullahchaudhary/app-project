import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final String text;
  final bool isSecondary;

  const CustomButton({
    super.key,
    this.onPressed,
    required this.text,
    this.isSecondary = false,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final backgroundColor = isSecondary
        ? colorScheme.secondaryContainer
        : colorScheme.primary;
    final foregroundColor = isSecondary
        ? colorScheme.onSecondaryContainer
        : colorScheme.onPrimary;

    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor,
        foregroundColor: foregroundColor,
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      onPressed: onPressed,
      child: Text(text, style: Theme.of(context).textTheme.titleMedium),
    );
  }
}
