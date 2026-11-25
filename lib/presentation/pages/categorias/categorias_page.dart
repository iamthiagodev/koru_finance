import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:koru_finance/app/theme/app_colors.dart';
import 'package:koru_finance/features/categorias/application/categoria_providers.dart';
import 'package:koru_finance/presentation/pages/categorias/widgets/categoria_card.dart';
import 'package:koru_finance/presentation/pages/categorias/widgets/categoria_segmented_control.dart';
import 'package:koru_finance/presentation/pages/categorias/categorias_constants.dart';
import 'package:koru_finance/presentation/shared/custom_app_bar.dart';
import 'package:koru_finance/presentation/shared/dashed_border.dart';
import 'package:koru_finance/presentation/shared/enums/tipo_lancamento.dart';

class CategoriasPage extends ConsumerWidget {
  const CategoriasPage({super.key});

  Widget _gridCategorias(List<IconeOpcao> itens, bool isDespesa) {
    final subtituloCard = isDespesa ? 'Despesa' : 'Receita';

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        mainAxisSpacing: 9,
        crossAxisSpacing: 9,
      ),
      itemCount: itens.length,
      itemBuilder: (context, index) {
        final item = itens[index];

        return CategoriaCard(
          isDespesa: isDespesa,
          title: item.semanticLabel ?? '',
          icone: item.icon,
          subtitle: subtituloCard,
        );
      },
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tipoSelecionado = ref.watch(tipoLancamentoProvider);

    final isDespesa = tipoSelecionado == TipoLancamento.despesa;

    final itens = isDespesa
        ? opcoesIconeCategoriaDespesa
        : opcoesIconeCategoriaReceitas;

    final categoriasAsync = ref.watch(
      categoriasPersonalidasProvider(tipoSelecionado),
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
          bottom: 112,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CategoriaSegmentedControl(
              selectedValue: tipoSelecionado,
              onChanged: (value) {
                ref.read(tipoLancamentoProvider.notifier).state = value;
              },
            ),

            const SizedBox(height: 20),

            Text('Categorias de ${tipoSelecionado.label.toLowerCase()}'),

            const SizedBox(height: 3),

            Text(
              '${itens.length} categorias disponíveis',
              style: const TextStyle(fontSize: 10, color: AppColors.muted),
            ),

            const SizedBox(height: 9),

            _gridCategorias(itens, isDespesa),

            const SizedBox(height: 21),

            const Text('Suas Categorias'),

            const SizedBox(height: 9),

            categoriasAsync.when(
              loading: () => const Padding(
                padding: EdgeInsets.symmetric(vertical: 16),
                child: Center(child: CircularProgressIndicator(strokeWidth: 2)),
              ),
              error: (_, __) => const _CategoriaVazia(),
              data: (categorias) {
                if (categorias.isEmpty) {
                  return const _CategoriaVazia();
                }

                return GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    mainAxisSpacing: 9,
                    crossAxisSpacing: 9,
                  ),
                  itemCount: categorias.length,
                  itemBuilder: (context, index) {
                    final categoria = categorias[index];
                    return CategoriaCard(
                      isDespesa: isDespesa,
                      title: categoria.nome,
                      icone: resolverIconeCategoria(categoria.icone),
                      subtitle: isDespesa ? 'Despesa' : 'Receita',
                    );
                  },
                );
              },
            ),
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
