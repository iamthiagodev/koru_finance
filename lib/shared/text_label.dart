import 'package:flutter/material.dart';

class TextLabel extends StatelessWidget {
  final String label;
  const TextLabel({super.key, required this.label});

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: Theme.of(context).textTheme.labelLarge?.copyWith(
        color: const Color(0xFF334155),
        fontWeight: FontWeight.w600,
      ),
    );
  }
}
