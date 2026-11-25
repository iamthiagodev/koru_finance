class Categoria {
  final int? id;
  final String nome;
  final String? icone;
  final String tipo;
  final String? criadoEm;
  final bool ativa;

  Categoria({
    this.id,
    required this.nome,
    required this.tipo,
    this.criadoEm,
    this.icone,
    this.ativa = true,
  });
}
