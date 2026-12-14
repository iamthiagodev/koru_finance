int converterParaCentavos(String valor) {
  final digitos = valor.replaceAll(RegExp(r'\D'), '');

  return int.tryParse(digitos) ?? 0;
}
