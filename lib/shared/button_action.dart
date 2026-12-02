import 'package:flutter/material.dart';
import 'package:koru_finance/app/theme/app_colors.dart';

class ButtonAction extends StatelessWidget {
  final VoidCallback? onSalvar;
  final Color? bgColor;
  final double borderRadius;
  final String texto;
  final Color? textColor;
  final bool showIcon;
  final bool showBorder;

  const ButtonAction({
    super.key,
    this.onSalvar,
    this.bgColor,
    this.showIcon = true,
    this.showBorder = false,
    this.borderRadius = 11,
    this.textColor,
    required this.texto,
  });

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      onPressed: onSalvar,
      style: FilledButton.styleFrom(
        backgroundColor: bgColor,
        foregroundColor: textColor ?? Colors.white,
        shape: RoundedRectangleBorder(
          side: showBorder
              ? const BorderSide(color: AppColors.border)
              : BorderSide.none,
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        textStyle: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        spacing: 9,
        children: [if (showIcon) const Icon(Icons.check), Text(texto)],
      ),
    );
  }
}
