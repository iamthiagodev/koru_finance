import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:koru_finance/features/categorias/application/categoria_providers.dart';
import 'package:koru_finance/features/categorias/domain/categoria.dart';
import 'package:koru_finance/presentation/shared/enums/tipo_lancamento.dart';

final cadastroCategoriaProvider =
    AsyncNotifierProvider<CadastroCategoriaNotifier, void>(
      CadastroCategoriaNotifier.new,
    );

class CadastroCategoriaNotifier extends AsyncNotifier<void> {
  @override
  FutureOr<void> build() {}

  Future<void> salvarCategoria({
    required int? id,
    required String nome,
    required TipoLancamento tipo,
    required String icone,
  }) async {
    state = const AsyncLoading();

    state = await AsyncValue.guard(() async {
      final repository = ref.read(categoriasRepoProvider);

      await repository.salvar(
        Categoria(id: id, nome: nome, tipo: _extrairTipo(tipo), icone: icone),
      );
    });
  }

  String _extrairTipo(TipoLancamento tipo) {
    switch (tipo) {
      case TipoLancamento.despesa:
        return 'DESPESA';
      case TipoLancamento.receita:
        return 'RECEITA';
    }
  }
}
