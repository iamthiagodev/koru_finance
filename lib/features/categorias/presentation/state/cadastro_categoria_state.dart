import 'package:flutter/foundation.dart';
import 'package:koru_finance/features/categorias/presentation/state/cadastro_categoria_form.dart';

@immutable
class CadastroCategoriaState {
  final int? id;
  final CadastroCategoriaForm form;
  final String? erroMensagem;
  final bool salvando;
  final bool salvoComSucesso;
  final bool carregandoInicial;

  const CadastroCategoriaState({
    this.id,
    this.erroMensagem,
    this.form = const CadastroCategoriaForm(),
    this.salvando = false,
    this.salvoComSucesso = false,
    this.carregandoInicial = false,
  });

  CadastroCategoriaState copyWith({
    int? id,
    CadastroCategoriaForm? form,
    String? erroMensagem,
    bool? salvando,
    bool? salvoComSucesso,
    bool? carregandoInicial,
    bool clearErro = false,
  }) {
    return CadastroCategoriaState(
      id: id ?? this.id,
      form: form ?? this.form,
      erroMensagem: clearErro ? null : (erroMensagem ?? this.erroMensagem),
      salvando: salvando ?? this.salvando,
      salvoComSucesso: salvoComSucesso ?? this.salvoComSucesso,
      carregandoInicial: carregandoInicial ?? this.carregandoInicial,
    );
  }
}
