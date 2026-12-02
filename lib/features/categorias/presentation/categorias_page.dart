import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:koru_finance/app/theme/app_colors.dart';
import 'package:koru_finance/features/categorias/application/categoria_providers.dart';
import 'package:koru_finance/features/categorias/presentation/widgets/categoria_bottom_sheet.dart';
import 'package:koru_finance/features/categorias/presentation/widgets/categoria_card.dart';
import 'package:koru_finance/features/categorias/presentation/widgets/categoria_segmented_control.dart';
import 'package:koru_finance/features/categorias/presentation/constants/categorias_constants.dart';
import 'package:koru_finance/shared/custom_app_bar.dart';
import 'package:koru_finance/shared/dashed_border.dart';
import 'package:koru_finance/shared/enums/tipo_lancamento.dart';

class CategoriasPage extends ConsumerWidget {
  const CategoriasPage({super.key});

  Widget _gridCategorias(List<IconeOpcao> itens, bool isDespesa) {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      separatorBuilder: (context, index) => const SizedBox(height: 8),
      itemCount: itens.length,
      itemBuilder: (context, index) {
        final item = itens[index];

        return CategoriaCard(
          isDespesa: isDespesa,
          title: item.semanticLabel ?? '',
          icone: item.icon,
          onTap: null,
        );
      },
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tipoSelecionado = ref.watch(tipoLancamentoControllerProvider);

    final isDespesa = tipoSelecionado == TipoLancamento.despesa;

    final itens = isDespesa
        ? opcoesIconeCategoriaDespesa
        : opcoesIconeCategoriaReceitas;

    final categoriasAsync = ref.watch(
      categoriasPersonalizadasProvider(tipoSelecionado),
    );

    return Scaffold(
      appBar: const CustomAppBar(
        title: 'Categorias',
        subtitle: 'Personalize sua organização',
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(
          top: 22,
          right: 20,
          left: 20,
          bottom: 96,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CategoriaSegmentedControl(
              selectedValue: tipoSelecionado,
              onChanged: (value) {
                ref
                    .read(tipoLancamentoControllerProvider.notifier)
                    .setTipo(value);
              },
            ),

            const SizedBox(height: 20),

            const Text('Suas Categorias'),

            const SizedBox(height: 9),

            categoriasAsync.when(
              loading: () => const Padding(
                padding: EdgeInsets.symmetric(vertical: 16),
                child: Center(child: CircularProgressIndicator(strokeWidth: 2)),
              ),
              error: (_, _) => const _CategoriaVazia(),
              data: (categorias) {
                if (categorias.isEmpty) {
                  return const _CategoriaVazia();
                }

                final iconeResolvido = resolverIconeCategoria;

                return ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 8),
                  itemCount: categorias.length,
                  itemBuilder: (context, index) {
                    final categoria = categorias[index];
                    final iconData = iconeResolvido(categoria.icone);

                    return CategoriaCard(
                      isDespesa: isDespesa,
                      title: categoria.nome,
                      icone: iconData,
                      onTap: () {
                        showModalBottomSheet(
                          context: context,
                          showDragHandle: true,
                          useSafeArea: true,
                          backgroundColor: Colors.white,
                          useRootNavigator: false,
                          builder: (context) {
                            return CategoriaBottomSheet(
                              categoriaId: categoria.id!,
                              inicialCategoria: categoria,
                              icone: iconData,
                              subTitulo:
                                  'Categoria personalizada · ${isDespesa ? 'Despesa' : 'Receita'}',
                            );
                          },
                        );
                      },
                    );
                  },
                );
              },
            ),

            const SizedBox(height: 21),

            Text('Categorias de ${tipoSelecionado.label.toLowerCase()}'),

            const SizedBox(height: 3),

            Text(
              '${itens.length} categorias disponíveis',
              style: const TextStyle(fontSize: 10, color: AppColors.muted),
            ),

            const SizedBox(height: 9),

            _gridCategorias(itens, isDespesa),
          ],
        ),
      ),
    );
  }

  IconData resolverIconeCategoria(String? key) {
    final todas = [
      ...opcoesIconeCategoriaDespesa,
      ...opcoesIconeCategoriaReceitas,
    ];

    for (final item in todas) {
      if (item.key == key) return item.icon;
    }

    return Icons.error_outline;
  }
}

class _CategoriaVazia extends StatelessWidget {
  const _CategoriaVazia();

  @override
  Widget build(BuildContext context) {
    return DashedBorder(
      dashWidth: 4,
      radius: 13,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              alignment: Alignment.center,
              height: 35,
              width: 35,
              decoration: BoxDecoration(
                color: const Color(0xFFEEF2F6),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(
                Icons.category_outlined,
                color: AppColors.muted,
                size: 20,
              ),
            ),
            const SizedBox(width: 8),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Nenhuma categoria personalizada',
                    style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600),
                  ),
                  Text(
                    'Crie categorias que combinam com sua rotina.',
                    style: TextStyle(fontSize: 8),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
