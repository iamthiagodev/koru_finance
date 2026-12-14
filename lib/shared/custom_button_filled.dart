import 'package:flutter/material.dart';

class CustomButtonFilled extends StatelessWidget {
  final String? tooltip;
  final VoidCallback onPressed;

  const CustomButtonFilled({super.key, this.tooltip, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return IconButton.filled(
      tooltip: tooltip,
      icon: const Icon(Icons.add),
      style: IconButton.styleFrom(
        backgroundColor: Colors.white,
        foregroundColor: Theme.of(context).colorScheme.primary,
      ),
      onPressed: onPressed,
    );
  }
}
