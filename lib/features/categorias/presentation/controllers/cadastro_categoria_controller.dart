import 'package:flutter/widgets.dart';
import 'package:koru_finance/core/utils/tipo_lancamento_helper.dart';
import 'package:koru_finance/features/categorias/application/categoria_providers.dart';
import 'package:koru_finance/features/categorias/domain/categoria.dart';
import 'package:koru_finance/features/categorias/presentation/state/cadastro_categoria_form.dart';
import 'package:koru_finance/features/categorias/presentation/state/cadastro_categoria_state.dart';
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

  void alterarTipo(TipoLancamento value) {
    state = state.copyWith(
      form: state.form.copyWith(tipo: value),
      clearErro: true,
    );
  }

  void alterarNome(String value) {
    state = state.copyWith(
      form: state.form.copyWith(nome: value),
      clearErro: true,
    );
  }

  void alterarIconKey(String value) {
    state = state.copyWith(
      form: state.form.copyWith(iconeKey: value),
      clearErro: true,
    );
  }

  void _carregarCategoria(int id) async {
    final repository = ref.read(categoriasRepositoryProvider);

    state = state.copyWith(clearErro: true);

    try {
      final categoria = await repository.buscarPorId(id);

      if (!ref.mounted) return;

      if (categoria == null) {
        state = state.copyWith(
          erroMensagem: 'Não foi possível encontrar a categoria.',
          carregandoInicial: false,
        );

        return;
      }

      state = state.copyWith(
        id: categoria.id,
        form: CadastroCategoriaForm(
          tipo: TipoLancamentoHelper.parseTipo(categoria.tipo),
          nome: categoria.nome,
          iconeKey: categoria.icone ?? '',
        ),
        carregandoInicial: false,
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
    if (state.salvando) return;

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
          nome: state.form.nome,
          tipo: TipoLancamentoHelper.extrairTipo(state.form.tipo),
          icone: state.form.iconeKey,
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
      debugPrint('Ocorreu um problema ao excluir categoria: $e');
      debugPrintStack(stackTrace: stackStrace);
    }
  }
}
