import 'package:koru_finance/core/database/database.dart';
import 'package:koru_finance/features/lancamentos/domain/lancamento.dart';

extension LancamentoMapper on LancamentosTableData {
  Lancamento toDomain() {
    return Lancamento(
      id: id,
      descricao: descricao,
      tipo: tipo,
      categoriaId: categoriaId,
      valorCentavos: valorCentavos,
      data: DateTime.parse(data),
      observacao: observacao,
      criadoEm: criadoEm,
      atualizadoEm: atualizadoEm,
    );
  }
}
