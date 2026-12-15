import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:koru_finance/app/routes_name.dart';
import 'package:koru_finance/app/theme/app_colors.dart';
import 'package:koru_finance/features/lancamentos/application/lancamento_providers.dart';
import 'package:koru_finance/features/lancamentos/domain/lancamento_com_categoria.dart';
import 'package:koru_finance/features/lancamentos/presentation/controllers/filtro_tipo_controller.dart';
import 'package:koru_finance/features/lancamentos/presentation/controllers/lancamento_pesquisa_controller.dart';
import 'package:koru_finance/features/lancamentos/presentation/widgets/lancamento_tile.dart';
import 'package:koru_finance/features/lancamentos/presentation/widgets/secao_dia_header.dart';
import 'package:koru_finance/shared/custom_app_bar.dart';
import 'package:koru_finance/shared/custom_button_filled.dart';
import 'package:koru_finance/shared/custom_search_bar.dart';
import 'package:koru_finance/shared/enums/tipo_lancamento.dart';
import 'package:koru_finance/shared/show_snackbar.dart';

enum FiltroTipo {
  todos('Todos'),
  despesas('Despesas'),
  receitas('Receitas');

  final String rotulo;

  const FiltroTipo(this.rotulo);

  TipoLancamento? get tipo => switch (this) {
    FiltroTipo.todos => null,
    FiltroTipo.despesas => TipoLancamento.despesa,
    FiltroTipo.receitas => TipoLancamento.receita,
  };
}

class LancamentosPage extends ConsumerStatefulWidget {
  const LancamentosPage({super.key});

  @override
  ConsumerState<LancamentosPage> createState() => _LancamentosPageState();
}

class _LancamentosPageState extends ConsumerState<LancamentosPage> {
  final TextEditingController _buscaCtrl = TextEditingController();

  @override
  void dispose() {
    _buscaCtrl.dispose();
    super.dispose();
  }

  void _irParaNovoLancamento(BuildContext context) async {
    final salvou = await context.pushNamed<bool>(AppRotas.cadastroLancamento);

    if (!context.mounted) return;

    if (salvou == true) {
      showSnackBar('Lançamento salvo com sucesso.', context);
    }
  }

  Map<DateTime, List<LancamentoComCategoria>> _agruparPorDia(
    List<LancamentoComCategoria> itens,
  ) {
    final ordenados = [...itens]
      ..sort((a, b) => b.lancamento.data.compareTo(a.lancamento.data));
    final mapa = <DateTime, List<LancamentoComCategoria>>{};

    for (final l in ordenados) {
      final data = l.lancamento.data;
      final dia = DateTime(data.year, data.month, data.day);

      (mapa[dia] ??= []).add(l);
    }

    return mapa;
  }

  String _rotuloDia(DateTime dia) {
    final hoje = DateTime.now();
    final hojeDia = DateTime(hoje.year, hoje.month, hoje.day);
    final diff = hojeDia.difference(dia).inDays;

    final dataFmt = DateFormat(
      "d 'de' MMMM",
      'pt_BR',
    ).format(dia).toUpperCase();

    if (diff == 0) return 'HOJE, $dataFmt';
    if (diff == 1) return 'ONTEM, $dataFmt';

    return dataFmt;
  }

  @override
  Widget build(BuildContext context) {
    final pesquisa = ref.read(lancamentoPesquisaControllerProvider.notifier);
    final filtro = ref.watch(filtroTipoControllerProvider);

    final lancamentosAsync = ref.watch(
      lancamentosFiltradosProvider(filtro.tipo),
    );

    final lancamentos = lancamentosAsync.maybeWhen(
      data: (lista) => lista,
      orElse: () => <LancamentoComCategoria>[],
    );

    final grupos = _agruparPorDia(lancamentos);

    ref.listen(lancamentosFiltradosProvider(filtro.tipo), (prev, next) {
      if (next.hasError && !next.isLoading) {
        showSnackBar('Falha ao listar os lancamentos', context);
      }
    });

    return Scaffold(
      appBar: CustomAppBar(
        title: 'Lançamentos',
        subtitle: 'Acompanhe tudo que entra e sai',
        action: CustomButtonFilled(
          tooltip: 'Novo lançamento',
          onPressed: () => _irParaNovoLancamento(context),
        ),
      ),
      body: SafeArea(
        child: GestureDetector(
          onTap: () => FocusScope.of(context).unfocus(),
          child: CustomScrollView(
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
                        children: [
                          CustomSearchBar(
                            hintText: 'Buscar lançamento',
                            onPressed: () {
                              pesquisa.limpar();
                              _buscaCtrl.clear();
                            },
                            onChanged: pesquisa.pesquisar,
                            controller: _buscaCtrl,
                          ),

                          const SizedBox(height: 16),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                '${lancamentos.length} ${lancamentos.length == 1 ? 'lançamento' : 'lançamentos'}',
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: AppColors.muted,
                                ),
                              ),
                              const Text(
                                'Saldo do mês: R\$ 0,00',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: AppColors.muted,
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 16),
                        ],
                      ),
                    ),

                    for (final entry in grupos.entries) ...[
                      SliverToBoxAdapter(
                        child: SecaoDiaHeader(dia: _rotuloDia(entry.key)),
                      ),

                      SliverList.separated(
                        itemCount: entry.value.length,
                        separatorBuilder: (_, _) => const Divider(
                          height: 0.5,
                          endIndent: 20,
                          color: AppColors.border,
                        ),
                        itemBuilder: (_, i) {
                          final item = entry.value[i];

                          return LancamentoTile(
                            lancamento: item.lancamento,
                            categoriaNome: item.categoriaNome,
                            categoriaIcone: item.categoriaIcone,
                          );
                        },
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
