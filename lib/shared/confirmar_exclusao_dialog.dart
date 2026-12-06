import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:koru_finance/app/theme/app_colors.dart';
import 'package:koru_finance/shared/button_action.dart';

class ConfirmarExclusaoDialog extends StatelessWidget {
  final String nome;
  final bool possuiLancamentos;
  const ConfirmarExclusaoDialog({
    super.key,
    required this.nome,
    required this.possuiLancamentos,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AlertDialog(
      backgroundColor: AppColors.bg,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.circular(12),
      ),
      icon: Container(
        padding: const EdgeInsets.all(10),
        decoration: const BoxDecoration(
          color: AppColors.redLight,
          shape: BoxShape.circle,
        ),
        child: const Icon(
          Icons.warning_amber_rounded,
          color: AppColors.red,
          size: 32,
        ),
      ),
      title: Text('Excluir categoria?', style: theme.textTheme.titleMedium),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            'Tem certeza que deseja exluir a categoria $nome? '
            'Essa ação não poderá ser desfeita.',
            softWrap: true,
            textAlign: TextAlign.center,
            style: theme.textTheme.labelMedium?.copyWith(
              color: Colors.grey.shade600,
            ),
          ),
        ],
      ),
      actions: [
        Center(
          child: Column(
            children: [
              _buildButtonAction(
                context: context,
                text: 'Deletar',
                confirmou: true,
              ),
              _buildButtonAction(
                context: context,
                text: 'Cancelar',
                confirmou: false,
                textColor: AppColors.texto,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildButtonAction({
    required BuildContext context,
    required String text,
    required bool confirmou,
    Color? textColor,
  }) {
    return ButtonAction(
      texto: text,
      bgColor: confirmou ? AppColors.red : Colors.white,
      onSalvar: () => context.pop(confirmou),
      showBorder: !confirmou,
      textColor: textColor,
      showIcon: false,
    );
  }
}
