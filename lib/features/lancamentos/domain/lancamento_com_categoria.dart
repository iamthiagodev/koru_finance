import 'package:koru_finance/features/lancamentos/domain/lancamento.dart';

class LancamentoComCategoria {
  final Lancamento lancamento;
  final String categoriaNome;
  final String? categoriaIcone;

  LancamentoComCategoria({
    required this.lancamento,
    required this.categoriaNome,
    this.categoriaIcone,
  });
}
