// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:koru_finance/shared/enums/tipo_lancamento.dart';

class CadastroCategoriaForm {
  final TipoLancamento tipo;
  final String nome;
  final String iconeKey;

  const CadastroCategoriaForm({
    this.tipo = TipoLancamento.despesa,
    this.nome = '',
    this.iconeKey = '',
  });

  CadastroCategoriaForm copyWith({
    TipoLancamento? tipo,
    String? nome,
    String? iconeKey,
  }) {
    return CadastroCategoriaForm(
      tipo: tipo ?? this.tipo,
      nome: nome ?? this.nome,
      iconeKey: iconeKey ?? this.iconeKey,
    );
  }

  bool get podeSalvar => nome.trim().isNotEmpty && iconeKey.isNotEmpty;
}
