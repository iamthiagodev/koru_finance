import 'package:flutter/foundation.dart';
import 'package:koru_finance/features/lancamentos/presentation/states/cadastro_lancamento_form.dart';

@immutable
class CadastroLancamentoState {
  final int? id;
  final CadastroLancamentoForm form;
  final String? erroMensagem;
  final bool salvando;
  final bool salvoComSucesso;
  final bool carregandoInicial;

  const CadastroLancamentoState({
    this.id,
    required this.form,
    this.erroMensagem,
    this.salvando = false,
    this.salvoComSucesso = false,
    this.carregandoInicial = false,
  });

  CadastroLancamentoState copyWith({
    int? id,
    CadastroLancamentoForm? form,
    String? erroMensagem,
    bool? salvando,
    bool? salvoComSucesso,
    bool? carregandoInicial,
    bool clearErro = false,
  }) {
    return CadastroLancamentoState(
      id: id ?? this.id,
      form: form ?? this.form,
      erroMensagem: clearErro ? null : (erroMensagem ?? this.erroMensagem),
      salvando: salvando ?? this.salvando,
      salvoComSucesso: salvoComSucesso ?? this.salvoComSucesso,
      carregandoInicial: carregandoInicial ?? this.carregandoInicial,
    );
  }
}
