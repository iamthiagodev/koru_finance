import 'package:flutter/material.dart';
import 'package:koru_finance/app/theme/app_colors.dart';

enum SnackType { sucesso, erro, aviso }

void showSnackBar(
  String msg,
  BuildContext context, {
  bool isError = false,
  bool isWarning = false,
}) {
  final typeResolved = isError
      ? SnackType.erro
      : isWarning
      ? SnackType.aviso
      : SnackType.sucesso;

  final (
    Color background,
    Color foreground,
    IconData icon,
  ) = switch (typeResolved) {
    SnackType.sucesso => (
      AppColors.greenLight,
      AppColors.green,
      Icons.check_circle_outline,
    ),

    SnackType.erro => (AppColors.redLight, AppColors.red, Icons.error_outline),

    SnackType.aviso => (
      AppColors.orangeLight,
      AppColors.orange,
      Icons.info_outline,
    ),
  };

  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        backgroundColor: background,
        dismissDirection: DismissDirection.horizontal,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        duration: const Duration(seconds: 4),
        content: Row(
          children: [
            Icon(icon, color: foreground, size: 20),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                msg,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: foreground,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
}
