import 'package:flutter/material.dart';
import 'package:koru_finance/app/theme/app_colors.dart';
import 'package:koru_finance/shared/enums/tipo_lancamento.dart';

class CategoriaSegmentedControl extends StatelessWidget {
  final TipoLancamento selectedValue;
  final ValueChanged<TipoLancamento> onChanged;

  const CategoriaSegmentedControl({
    super.key,
    required this.selectedValue,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: const Color(0xFFE9EEF3),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        spacing: 4,
        children: TipoLancamento.values.map((option) {
          final bool isActive = option == selectedValue;
          final bool isDespesa = selectedValue == TipoLancamento.despesa;

          return Expanded(
            child: GestureDetector(
              onTap: () => onChanged(option),
              behavior: HitTestBehavior.opaque,
              child: AnimatedContainer(
                alignment: Alignment.center,
                duration: const Duration(milliseconds: 180),
                curve: Curves.easeOut,
                height: 36,
                decoration: BoxDecoration(
                  color: isActive ? Colors.white : Colors.transparent,
                  borderRadius: BorderRadius.circular(9),
                  boxShadow: isActive
                      ? [
                          BoxShadow(
                            color: const Color(
                              0xFF0F172A,
                            ).withValues(alpha: 0.08),
                            offset: const Offset(0, 1),
                            blurRadius: 3,
                          ),
                        ]
                      : null,
                ),
                child: Text(
                  option.label,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: isActive
                        ? (isDespesa ? AppColors.red : AppColors.green)
                        : AppColors.muted,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
