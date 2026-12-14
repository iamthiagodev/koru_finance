import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:koru_finance/app/routes_name.dart';
import 'package:koru_finance/app/theme/app_colors.dart';
import 'package:koru_finance/features/lancamentos/domain/lancamento.dart';
import 'package:koru_finance/features/lancamentos/presentation/widgets/secao_dia_header.dart';
import 'package:koru_finance/shared/custom_app_bar.dart';
import 'package:koru_finance/shared/custom_button_filled.dart';
import 'package:koru_finance/shared/show_snackbar.dart';

List<Lancamento> mock = [
  Lancamento(
    descricao: 'Teste 1',
    tipo: 'RECEITA',
    categoria: 1,
    valorCentavos: 20,
    data: DateTime(2026, 12, 14),
  ),
  Lancamento(
    descricao: 'Teste 2',
    tipo: 'DESPESA',
    categoria: 4,
    valorCentavos: 20,
    data: DateTime(2026, 12, 13),
  ),
  Lancamento(
    descricao: 'Teste 3',
    tipo: 'RECEITA',
    categoria: 3,
    valorCentavos: 20,
    data: DateTime(2026, 11, 10),
  ),
];

class LancamentosPage extends StatefulWidget {
  const LancamentosPage({super.key});

  @override
  State<LancamentosPage> createState() => _LancamentosPageState();
}

class _LancamentosPageState extends State<LancamentosPage> {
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

  Map<DateTime, List<Lancamento>> _agruparPorDia(List<Lancamento> itens) {
    final ordenados = [...itens]..sort((a, b) => b.data.compareTo(a.data));
    final mapa = <DateTime, List<Lancamento>>{};

    for (final l in ordenados) {
      final data = l.data;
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
    final grupos = _agruparPorDia(mock);

    return Scaffold(
      appBar: CustomAppBar(
        title: 'Lançamentos',
        subtitle: 'Acompanha tudo que entra e sai',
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
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '${mock.length} ${mock.length == 1 ? 'lançamento' : 'lançamentos'}',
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
                    ),

                    for (final entry in grupos.entries) ...[
                      SliverToBoxAdapter(
                        child: SecaoDiaHeader(dia: _rotuloDia(entry.key)),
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
