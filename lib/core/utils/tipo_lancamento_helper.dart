import 'package:koru_finance/shared/enums/tipo_lancamento.dart';

class TipoLancamentoHelper {
  static TipoLancamento parseTipo(String tipo) => tipo.toUpperCase() == 'RECEITA'
      ? TipoLancamento.receita
      : TipoLancamento.despesa;

  static String extrairTipo(TipoLancamento tipo) {
    switch (tipo) {
      case TipoLancamento.despesa:
        return 'DESPESA';
      case TipoLancamento.receita:
        return 'RECEITA';
    }
  }
}