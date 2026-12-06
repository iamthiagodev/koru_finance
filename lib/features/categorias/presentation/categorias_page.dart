import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:koru_finance/app/routes_name.dart';
import 'package:koru_finance/app/theme/app_colors.dart';
import 'package:koru_finance/features/categorias/application/categoria_providers.dart';
import 'package:koru_finance/features/categorias/domain/categoria.dart';
import 'package:koru_finance/features/categorias/presentation/controllers/categoria_pesquisa_controller.dart';
import 'package:koru_finance/features/categorias/presentation/widgets/categoria_bottom_sheet.dart';
import 'package:koru_finance/features/categorias/presentation/widgets/categoria_card.dart';
import 'package:koru_finance/features/categorias/presentation/widgets/categoria_segmented_control.dart';
import 'package:koru_finance/features/categorias/presentation/constants/categorias_constants.dart';
import 'package:koru_finance/shared/custom_app_bar.dart';
import 'package:koru_finance/shared/custom_search_bar.dart';
import 'package:koru_finance/shared/dashed_border.dart';
import 'package:koru_finance/shared/enums/tipo_lancamento.dart';
import 'package:koru_finance/shared/show_snackbar.dart';

class CategoriasPage extends ConsumerStatefulWidget {
  const CategoriasPage({super.key});

  @override
  ConsumerState<CategoriasPage> createState() => _CategoriasPageState();
}

class _CategoriasPageState extends ConsumerState<CategoriasPage> {
  final TextEditingController _buscaCtrl = TextEditingController();

  @override
  void dispose() {
    _buscaCtrl.dispose();
    super.dispose();
  }

  void _abrirDetalhes(Categoria categoria, IconData iconData, bool isDespesa) {
    FocusScope.of(context).unfocus();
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
  }

  IconData _resolverIconeCategoria(String? key) {
    final todas = [
      ...opcoesIconeCategoriaDespesa,
      ...opcoesIconeCategoriaReceitas,
    ];

    for (final item in todas) {
      if (item.key == key) return item.icon;
    }

    return Icons.error_outline;
  }

  CategoriaCard _buildCards(Categoria categoria, bool isDespesa) {
    final iconData = _resolverIconeCategoria(categoria.icone);

    return CategoriaCard(
      isDespesa: isDespesa,
      title: categoria.nome,
      icone: iconData,
      onTap: () => _abrirDetalhes(categoria, iconData, isDespesa),
    );
  }

  void _irParaNovaCategoria(BuildContext context) async {
    final salvou = await context.pushNamed<bool>(AppRotas.cadastroCategoria);

    if (!context.mounted) return;

    if (salvou == true) {
      showSnackBar('Categoria salva com sucesso.', context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final tipoSelecionado = ref.watch(tipoLancamentoControllerProvider);
    final isDespesa = tipoSelecionado == TipoLancamento.despesa;
    
    final itens = isDespesa
        ? opcoesIconeCategoriaDespesa
        : opcoesIconeCategoriaReceitas;

    final pesquisa = ref.read(categoriaPesquisaControllerProvider.notifier);
    final theme = Theme.of(context);

    final categoriasAsync = ref.watch(
      categoriasFiltradasProvider(tipo: tipoSelecionado),
    );

    ref.listen(categoriasFiltradasProvider(tipo: tipoSelecionado), (
      prev,
      next,
    ) {
      if (next.hasError && !next.isLoading) {
        showSnackBar('Falha ao listar as categorias', context);
      }
    });

    return Scaffold(
      appBar: CustomAppBar(
        title: 'Categorias',
        subtitle: 'Personalize sua organização',
        action: IconButton.filled(
          tooltip: 'Nova categoria',
          icon: const Icon(Icons.add),
          style: IconButton.styleFrom(
            backgroundColor: Colors.white,
            foregroundColor: Theme.of(context).colorScheme.primary,
          ),
          onPressed: () => _irParaNovaCategoria(context),
        ),
      ),
      body: GestureDetector(
        onTap: () {
          FocusScope.of(context).unfocus();
        },
        child: CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.only(
                top: 22,
                right: 20,
                left: 20,
                bottom: 96,
              ),
              sliver: SliverMainAxisGroup(
                slivers: [
                  SliverToBoxAdapter(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomSearchBar(
                          controller: _buscaCtrl,
                          hintText: 'Pesquisar categoria',
                          onChanged: pesquisa.pesquisar,
                          onPressed: () {
                            pesquisa.limpar();
                            _buscaCtrl.clear();
                          },
                        ),
                        const SizedBox(height: 20),
                        CategoriaSegmentedControl(
                          selectedValue: tipoSelecionado,
                          onChanged: (value) => ref
                              .read(tipoLancamentoControllerProvider.notifier)
                              .setTipo(value),
                        ),
                        const SizedBox(height: 20),
                        Text(
                          'Suas Categorias',
                          style: theme.textTheme.labelLarge,
                        ),
                        const SizedBox(height: 3),
                      ],
                    ),
                  ),

                  categoriasAsync.when(
                    loading: () => const SliverToBoxAdapter(
                      child: Padding(
                        padding: EdgeInsets.symmetric(vertical: 16),
                        child: Center(
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                      ),
                    ),
                    error: (_, _) => const SliverToBoxAdapter(
                      child: Text('Não foi possível carregar as categorias.'),
                    ),
                    data: (categorias) {
                      if (categorias.isEmpty) {
                        return const SliverToBoxAdapter(
                          child: _CategoriaVazia(),
                        );
                      }

                      return SliverMainAxisGroup(
                        slivers: [
                          SliverToBoxAdapter(
                            child: Padding(
                              padding: const EdgeInsets.only(bottom: 9),
                              child: Text(
                                '${categorias.length} ${categorias.length == 1 ? 'categoria' : 'categorias'}',
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: AppColors.muted,
                                ),
                              ),
                            ),
                          ),

                          if (categorias.length <= 5)
                            SliverList.separated(
                              separatorBuilder: (c, i) =>
                                  const SizedBox(height: 4),
                              itemCount: categorias.length,
                              itemBuilder: (context, index) {
                                final categoria = categorias[index];
                                return _buildCards(categoria, isDespesa);
                              },
                            )
                          else
                            SliverGrid.builder(
                              itemCount: categorias.length,
                              gridDelegate:
                                  const SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 2,
                                    mainAxisSpacing: 4,
                                    crossAxisSpacing: 4,
                                    mainAxisExtent: 58,
                                  ),
                              itemBuilder: (context, index) {
                                final categoria = categorias[index];
                                return _buildCards(categoria, isDespesa);
                              },
                            ),
                        ],
                      );
                    },
                  ),
                  SliverList.list(
                    children: [
                      const SizedBox(height: 21),

                      Text(
                        'Categorias Padrão',
                        style: theme.textTheme.labelLarge,
                      ),

                      const SizedBox(height: 3),

                      Text(
                        '${itens.length} categorias',
                        style: const TextStyle(
                          fontSize: 10,
                          color: AppColors.muted,
                        ),
                      ),

                      const SizedBox(height: 9),
                    ],
                  ),

                  SliverList.separated(
                    itemCount: itens.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: 4),
                    itemBuilder: (context, index) {
                      final item = itens[index];

                      return CategoriaCard(
                        isDespesa: isDespesa,
                        title: item.semanticLabel ?? '',
                        icone: item.icon,
                        onTap: null,
                      );
                    },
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
