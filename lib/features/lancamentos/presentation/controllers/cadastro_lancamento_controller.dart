import 'package:flutter/material.dart';
import 'package:koru_finance/core/utils/converters.dart';
import 'package:koru_finance/core/utils/tipo_lancamento_helper.dart';
import 'package:koru_finance/features/lancamentos/application/lancamento_providers.dart';
import 'package:koru_finance/features/lancamentos/domain/lancamento.dart';
import 'package:koru_finance/features/lancamentos/presentation/states/cadastro_lancamento_form.dart';
import 'package:koru_finance/features/lancamentos/presentation/states/cadastro_lancamento_state.dart';
import 'package:koru_finance/shared/enums/tipo_lancamento.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'cadastro_lancamento_controller.g.dart';

@riverpod
class CadastroLancamentoController extends _$CadastroLancamentoController {
  @override
  CadastroLancamentoState build({int? id}) {
    if (id != null) {
      Future.microtask(() => _carregarLancamento(id));
      return CadastroLancamentoState(
        id: id,
        carregandoInicial: true,
        form: CadastroLancamentoForm(),
      );
    }
    return CadastroLancamentoState(form: CadastroLancamentoForm());
  }

  void _carregarLancamento(int id) async {
    final repo = ref.read(lancamentoRepositoryProvider);

    state = state.copyWith(clearErro: true);

    try {
      final l = await repo.buscarPorId(id);

      if (l == null) {
        state = state.copyWith(
          erroMensagem: 'Lancamento não encontrado.',
          carregandoInicial: false,
        );

        return;
      }

      state = state.copyWith(
        id: l.id,
        carregandoInicial: false,
        form: CadastroLancamentoForm(
          descricao: l.descricao,
          tipo: TipoLancamentoHelper.parseTipo(l.tipo),
          valor: l.valorCentavos,
          categoriaId: l.categoriaId,
          data: l.data,
          observacao: l.observacao,
        ),
      );
    } catch (_) {
      if (!ref.mounted) return;

      state = state.copyWith(
        erroMensagem: 'Não foi possível carregar o lancamento.',
        carregandoInicial: false,
      );
    }
  }

  Future<void> salvarLancamento() async {
    if (state.salvando) return;

    final repo = ref.read(lancamentoRepositoryProvider);

    try {
      state = state.copyWith(
        clearErro: true,
        salvando: true,
        salvoComSucesso: false,
      );

      final f = state.form;

      if (f.categoriaId != null) {
        await repo.salvar(
          Lancamento(
            id: state.id,
            descricao: f.descricao,
            tipo: TipoLancamentoHelper.extrairTipo(f.tipo),
            categoriaId: f.categoriaId ?? 0,
            valorCentavos: f.valor,
            data: f.data,
            observacao: f.observacao,
          ),
        );
      } else {
        debugPrint('Categoria não informada');
        return;
      }

      if (!ref.mounted) return;
      state = state.copyWith(salvando: false, salvoComSucesso: true);
    } catch (e) {
      if (!ref.mounted) return;

      state = state.copyWith(
        erroMensagem: 'Ocorreu um problema ao salvar o lançamento.',
      );
    }
  }

  Future<void> deletarLancamento(int id) async {
    final repo = ref.read(lancamentoRepositoryProvider);

    try {
      await repo.deletar(id);
    } catch (e, st) {
      debugPrint('Erro ao tentar exluir o lançamento: $e');
      debugPrintStack(stackTrace: st);
    }
  }

  void alterarTipo(TipoLancamento value) {
    state = state.copyWith(
      form: state.form.copyWith(tipo: value, clearCategoria: true),
      clearErro: true,
    );
  }

  void alterarCategoria(int value) {
    state = state.copyWith(
      form: state.form.copyWith(categoriaId: value),
      clearErro: true,
    );
  }

  void alterarDescricao(String value) {
    state = state.copyWith(
      form: state.form.copyWith(descricao: value),
      clearErro: true,
    );
  }

  void alterarValor(String value) {
    state = state.copyWith(
      form: state.form.copyWith(valor: converterParaCentavos(value)),
      clearErro: true,
    );
  }

  void alterarData(DateTime value) {
    state = state.copyWith(
      form: state.form.copyWith(data: value),
      clearErro: true,
    );
  }

  void alterarObservacao(String value) {
    state = state.copyWith(
      form: state.form.copyWith(observacao: value),
      clearErro: true,
    );
  }
}
