// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:koru_finance/shared/enums/tipo_lancamento.dart';

class CadastroLancamentoForm {
  final TipoLancamento tipo;
  final String descricao;
  final int valor;
  final int? categoriaId;
  final DateTime data;
  final String? observacao;

  CadastroLancamentoForm({
    this.tipo = TipoLancamento.despesa,
    this.descricao = '',
    this.valor = 0,
    this.categoriaId,
    DateTime? data,
    this.observacao,
  }) : data = data ?? DateTime.now();

  CadastroLancamentoForm copyWith({
    TipoLancamento? tipo,
    String? descricao,
    int? valor,
    int? categoriaId,
    DateTime? data,
    String? observacao,
    bool clearCategoria = false,
  }) {
    return CadastroLancamentoForm(
      tipo: tipo ?? this.tipo,
      descricao: descricao ?? this.descricao,
      valor: valor ?? this.valor,
      categoriaId: clearCategoria ? null : (categoriaId ?? this.categoriaId),
      data: data ?? this.data,
      observacao: observacao ?? this.observacao,
    );
  }
}
