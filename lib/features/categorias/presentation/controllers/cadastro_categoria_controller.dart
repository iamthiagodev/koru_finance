import 'package:flutter/widgets.dart';
import 'package:koru_finance/features/categorias/application/categoria_providers.dart';
import 'package:koru_finance/features/categorias/domain/categoria.dart';
import 'package:koru_finance/features/categorias/presentation/cadastro_categoria_state.dart';
import 'package:koru_finance/shared/enums/tipo_lancamento.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'cadastro_categoria_controller.g.dart';

@riverpod
class CadastroCategoriaController extends _$CadastroCategoriaController {
  @override
  CadastroCategoriaState build({int? id}) {
    if (id != null) {
      Future.microtask(() => _carregarCategoria(id));
      return CadastroCategoriaState(id: id, carregandoInicial: true);
    }

    return const CadastroCategoriaState();
  }

  void alterarTipo(TipoLancamento novoTipo) {
    state = state.copyWith(tipo: novoTipo, iconeKey: '', clearErro: true);
  }

  void alterarNome(String novoNome) {
    state = state.copyWith(nome: novoNome, clearErro: true);
  }

  void selecionarIcone(String iconeKey) {
    state = state.copyWith(iconeKey: iconeKey, clearErro: true);
  }

  void _carregarCategoria(int id) async {
    final repository = ref.read(categoriasRepositoryProvider);

    state = state.copyWith(clearErro: true);

    try {
      final categoria = await repository.buscarPorId(id);

      if (!ref.mounted) return;

      if (categoria == null) {
        state = state.copyWith(
          erroMensagem: 'Categoria não encontrada.',
          carregandoInicial: false,
        );

        return;
      }

      state = state.copyWith(
        id: categoria.id,
        nome: categoria.nome,
        tipo: _parseTipo(categoria.tipo),
        carregandoInicial: false,
        iconeKey: categoria.icone,
      );
    } catch (_) {
      if (!ref.mounted) return;

      state = state.copyWith(
        carregandoInicial: false,
        erroMensagem: 'Não foi possível carregar a categoria.',
      );
    }
  }

  Future<void> salvarCategoria() async {
    if (state.salvando && state.podeSalvar) return;

    final repository = ref.read(categoriasRepositoryProvider);

    state = state.copyWith(
      salvando: true,
      clearErro: true,
      salvoComSucesso: false,
    );

    try {
      await repository.salvar(
        Categoria(
          id: state.id,
          nome: state.nome.trim(),
          tipo: _extrairTipo(state.tipo),
          icone: state.iconeKey,
        ),
      );

      if (!ref.mounted) return;
      state = state.copyWith(salvando: false, salvoComSucesso: true);
    } catch (_) {
      if (!ref.mounted) return;

      state = state.copyWith(
        salvando: false,
        erroMensagem: 'Não foi possível salvar a categoria.',
      );
    }
  }

  Future<void> desativarCategoria(int id) async {
    final repository = ref.read(categoriasRepositoryProvider);

    try {
      await repository.excluir(id);
    } catch (e, stackStrace) {
      debugPrint('Erro ao excluir categoria: $e');
      debugPrintStack(stackTrace: stackStrace);
    }
  }

  Future<void> removerCategoria(int id) async {
    final repository = ref.read(categoriasRepositoryProvider);

    try {
      await repository.excluir(id);
    } catch (e, stackStrace) {
      debugPrint('Erro ao excluir categoria: $e');
      debugPrintStack(stackTrace: stackStrace);
    }
  }

  TipoLancamento _parseTipo(String tipo) => tipo.toUpperCase() == 'RECEITA'
      ? TipoLancamento.receita
      : TipoLancamento.despesa;

  String _extrairTipo(TipoLancamento tipo) {
    switch (tipo) {
      case TipoLancamento.despesa:
        return 'DESPESA';
      case TipoLancamento.receita:
        return 'RECEITA';
    }
  }
}
