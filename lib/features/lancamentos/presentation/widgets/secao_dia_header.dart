import 'package:flutter/material.dart';

class SecaoDiaHeader extends StatelessWidget {
  final String dia;
  const SecaoDiaHeader({super.key, required this.dia});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Text(
        dia,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
          color: Colors.black45,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.6,
        ),
      ),
    );
  }
}
