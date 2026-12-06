import 'package:flutter/material.dart';

class TextLabel extends StatelessWidget {
  final String label;
  const TextLabel({super.key, required this.label});

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: const TextStyle(
        color: Color(0xFF334155),
        fontSize: 11,
        fontWeight: FontWeight.w600,
      ),
    );
  }
}
