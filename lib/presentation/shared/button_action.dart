import 'package:flutter/material.dart';

class ButtonAction extends StatelessWidget {
  final VoidCallback? onSalvar;
  final Color bgColor;
  final String texto;

  const ButtonAction({
    super.key,
    this.onSalvar,
    required this.bgColor,
    required this.texto,
  });

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      onPressed: onSalvar,
      style: FilledButton.styleFrom(
        backgroundColor: bgColor,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(11)),
        textStyle: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: 9,
        children: [const Icon(Icons.check), Text(texto)],
      ),
    );
  }
}
