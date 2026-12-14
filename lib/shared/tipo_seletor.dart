import 'package:flutter/material.dart';
import 'package:koru_finance/app/theme/app_colors.dart';
import 'package:koru_finance/shared/custom_choice_chip.dart';
import 'package:koru_finance/shared/enums/tipo_lancamento.dart';

class TipoSeletor extends StatelessWidget {
  final TipoLancamento tipoSelecionado;
  final ValueChanged<TipoLancamento> onChanged;

  const TipoSeletor({
    super.key,
    required this.tipoSelecionado,
    required this.onChanged,
  });

  Color _buildBorderColorByType(TipoLancamento tipo) {
    if (tipo == TipoLancamento.despesa) return const Color(0xFFF2B8B8);
    if (tipo == TipoLancamento.receita) return const Color(0xFF9AD8AC);

    return AppColors.border;
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 9,
      children: TipoLancamento.values.map((tipo) {
        final isSelected = tipo == tipoSelecionado;
        final isDespesa = tipo == TipoLancamento.despesa;

        return Expanded(
          child: CustomChoiceChip(
            label: tipo.label,
            isSelected: isSelected,
            textColor: isDespesa ? AppColors.red : AppColors.green,
            borderColor: _buildBorderColorByType(tipo),
            icone: isDespesa ? Icons.trending_down : Icons.trending_up,
            selectedColor: isDespesa
                ? AppColors.redLight
                : AppColors.greenLight,
            onSelected: (value) {
              if (value) {
                onChanged(tipo);
              }
            },
          ),
        );
      }).toList(),
    );
  }
}
