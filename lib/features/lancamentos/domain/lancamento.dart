class Lancamento {
  final int? id;
  final int categoriaId;
  final String descricao;
  final String tipo;
  final int valorCentavos;
  final DateTime data;
  final String? observacao;

  final String? criadoEm;
  final String? atualizadoEm;

  Lancamento({
    this.id,
    required this.descricao,
    required this.tipo,
    required this.categoriaId,
    required this.valorCentavos,
    required this.data,
    this.observacao,
    this.criadoEm,
    this.atualizadoEm,
  });
}
