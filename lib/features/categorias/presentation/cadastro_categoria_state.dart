// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/foundation.dart';

import 'package:koru_finance/shared/enums/tipo_lancamento.dart';

@immutable
class CadastroCategoriaState {
  final int? id;
  final String nome;
  final TipoLancamento tipo;
  final String iconeKey;
  final String? erroMensagem;
  final bool salvando;
  final bool salvoComSucesso;
  final bool carregandoInicial;

  const CadastroCategoriaState({
    this.id,
    this.nome = '',
    this.tipo = TipoLancamento.despesa,
    this.iconeKey = '',
    this.erroMensagem,
    this.salvando = false,
    this.salvoComSucesso = false,
    this.carregandoInicial = false,
  });

  bool get podeSalvar =>
      !salvando &&
      !carregandoInicial &&
      nome.trim().isNotEmpty &&
      iconeKey.trim().isNotEmpty;

  CadastroCategoriaState copyWith({
    int? id,
    String? nome,
    TipoLancamento? tipo,
    String? iconeKey,
    String? erroMensagem,
    bool? salvando,
    bool? salvoComSucesso,
    bool? carregandoInicial,
    bool clearErro = false,
  }) {
    return CadastroCategoriaState(
      id: id ?? this.id,
      nome: nome ?? this.nome,
      tipo: tipo ?? this.tipo,
      iconeKey: iconeKey ?? this.iconeKey,
      erroMensagem: clearErro ? null : (erroMensagem ?? this.erroMensagem),
      salvando: salvando ?? this.salvando,
      salvoComSucesso: salvoComSucesso ?? this.salvoComSucesso,
      carregandoInicial: carregandoInicial ?? this.carregandoInicial,
    );
  }
}
