import 'package:flutter/material.dart';
import 'package:koru_finance/app/theme/app_colors.dart';
import 'package:koru_finance/features/categorias/presentation/utils/categoria_utills.dart';
import 'package:koru_finance/features/lancamentos/domain/lancamento.dart';

class LancamentoTile extends StatelessWidget {
  final Lancamento lancamento;
  final String? categoriaNome;
  final String? categoriaIcone;
  const LancamentoTile({
    super.key,
    required this.lancamento,
    this.categoriaNome,
    this.categoriaIcone,
  });

  static const _radius = 11.0;

  @override
  Widget build(BuildContext context) {
    final l = lancamento;
    final theme = Theme.of(context);
    final receita = l.valorCentavos >= 0;
    final cor = receita ? AppColors.green : AppColors.red;

    return ListTile(
      dense: true,
      contentPadding: const EdgeInsets.all(0),
      leading: Container(
        height: 38,
        width: 38,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(_radius),
          color: receita ? AppColors.greenLight : AppColors.background,
        ),
        child: Icon(
          CategoriaUtills.resolverIconeCategoria(categoriaIcone),
          size: 19,
          color: cor,
        ),
      ),
      title: Text(
        l.valorCentavos.toString(),
        style: theme.textTheme.titleSmall?.copyWith(
          fontWeight: FontWeight.w700,
        ),
      ),
      subtitle: categoriaNome != null
          ? Text(
              categoriaNome!,
              style: theme.textTheme.labelSmall?.copyWith(
                color: AppColors.muted,
                fontWeight: FontWeight.w300,
              ),
            )
          : null,
    );
  }
}
