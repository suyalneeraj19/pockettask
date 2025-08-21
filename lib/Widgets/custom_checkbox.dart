import 'package:flutter/material.dart';

class CustomCheckbox extends StatelessWidget {
  final bool isDone;
  final VoidCallback onTap;

  const CustomCheckbox({super.key, required this.isDone, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 28,
        height: 28,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: isDone ? theme.colorScheme.secondary : Colors.transparent,
          border: Border.all(color: isDone ? theme.colorScheme.secondary : theme.colorScheme.onSurface.withOpacity(0.5), width: 2),
        ),
        child: isDone ? const Icon(Icons.check, color: Colors.white, size: 18) : null,
      ),
    );
  }
}
