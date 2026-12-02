enum TipoLancamento {
  despesa('Despesas'),
  receita('Receitas');

  final String label;

  const TipoLancamento(this.label);
}
