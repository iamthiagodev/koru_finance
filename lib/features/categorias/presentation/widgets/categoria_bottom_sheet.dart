import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:koru_finance/app/routes_name.dart';
import 'package:koru_finance/app/theme/app_colors.dart';
import 'package:koru_finance/features/categorias/application/categoria_providers.dart';
import 'package:koru_finance/features/categorias/domain/categoria.dart';
import 'package:koru_finance/features/lancamentos/application/lancamento_providers.dart';
import 'package:koru_finance/shared/confirmar_exclusao_dialog.dart';
import 'package:koru_finance/shared/enums/tipo_lancamento.dart';
import 'package:koru_finance/shared/show_snackbar.dart';

class CategoriaBottomSheet extends ConsumerWidget {
  final int categoriaId;
  final Categoria? inicialCategoria;
  final IconData icone;
  final String subTitulo;

  const CategoriaBottomSheet({
    super.key,
    this.inicialCategoria,
    required this.categoriaId,
    required this.subTitulo,
    required this.icone,
  });

  Future<void> _solicitarExclusao(
    BuildContext context,
    WidgetRef ref,
    Categoria categoria,
  ) async {
    final id = categoria.id;

    if (id == null) return;

    try {
      final repository = ref.read(categoriasRepositoryProvider);

      final possuiLancamentos = await ref.read(
        lancamentoPossuiCategoriaProvider(id).future,
      );
      if (!context.mounted) return;

      final confirmou = await showDialog<bool>(
        context: context,
        builder: (context) {
          return ConfirmarExclusaoDialog(
            nome: categoria.nome,
            possuiLancamentos: possuiLancamentos,
          );
        },
      );

      if (confirmou != true) return;

      if (possuiLancamentos) {
        await repository.desativar(id);
      } else {
        await repository.excluir(id);
      }

      if (!context.mounted) return;

      context.pop(); // para fechar o bottom sheet
    } catch (e, stackStrace) {
      debugPrint('Erro em executar a remoção/desativação: $e');
      debugPrintStack(stackTrace: stackStrace);
    }
  }

  Future<void> _solicitarEdicao(BuildContext context, int? id) async {
    if (!context.mounted) return;

    final editou = await context.pushNamed<bool>(
      AppRotas.editarCategoria,
      pathParameters: {'id': '$id'},
    );

    if (!context.mounted) return;

    if (editou == true) {
      showSnackBar('Categoria salva com sucesso.', context);
      context.pop();
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final isDespesa = inicialCategoria?.tipo == 'DESPESA';

    final categoriasAsync = ref.watch(
      categoriasFiltradasProvider(
        tipo: isDespesa ? TipoLancamento.despesa : TipoLancamento.receita,
      ),
    );

    final Categoria? categoriaAtual = categoriasAsync.maybeWhen(
      data: (lista) {
        for (final item in lista) {
          if (item.id == categoriaId) return item;
        }
        return null;
      },
      orElse: () => inicialCategoria,
    );

    final categoria = categoriaAtual ?? inicialCategoria;

    if (categoria == null) {
      return const SizedBox.shrink();
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Column(
        children: [
          Row(
            spacing: 8,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Flexible(
                child: Container(
                  height: 45,
                  width: 45,
                  decoration: BoxDecoration(
                    color: isDespesa
                        ? AppColors.redLight
                        : AppColors.greenLight,
                    borderRadius: BorderRadius.circular(13),
                  ),
                  child: Icon(
                    icone,
                    color: isDespesa ? AppColors.red : AppColors.green,
                  ),
                ),
              ),
              Flexible(
                child: Text(
                  categoria.nome,
                  style: theme.textTheme.labelLarge,
                  overflow: TextOverflow.clip,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            subTitulo,
            style: theme.textTheme.labelSmall?.copyWith(color: AppColors.muted),
          ),
          const SizedBox(height: 8),

          const Divider(
            height: 1,
            radius: BorderRadius.all(Radius.circular(12)),
          ),

          Column(
            children: [
              ListTile(
                leading: const Icon(Icons.edit_outlined),
                title: Text(
                  'Editar categoria',
                  style: theme.textTheme.labelMedium,
                ),
                onTap: () => _solicitarEdicao(context, categoria.id),
              ),
              ListTile(
                leading: const Icon(Icons.receipt_long_outlined),
                title: Text(
                  'Ver lançamentos',
                  style: theme.textTheme.labelMedium,
                ),
                onTap: () =>
                    showSnackBar('Funcionalidade em desenvolvimento', context),
              ),
              ListTile(
                leading: const Icon(Icons.delete_outline),
                iconColor: AppColors.red,
                title: Text(
                  'Excluir',
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: AppColors.red,
                  ),
                ),
                onTap: () => _solicitarExclusao(context, ref, categoria),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
