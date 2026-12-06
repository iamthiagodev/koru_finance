class Categoria {
  final int? id;
  final String nome;
  final String? icone;
  final String tipo;
  final String? criadoEm;
  final int? cor;
  final bool ativa;

  Categoria({
    this.id,
    required this.nome,
    required this.tipo,
    this.criadoEm,
    this.icone,
    this.cor,
    this.ativa = true,
  });
}
