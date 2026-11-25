import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:koru_finance/core/database/daos/categorias_dao.dart';
import 'package:koru_finance/features/categorias/data/categoria_repository_impl.dart';
import 'package:koru_finance/features/categorias/domain/categoria.dart';
import 'package:koru_finance/features/categorias/domain/categoria_repository.dart';
import 'package:koru_finance/presentation/shared/enums/tipo_lancamento.dart';

final categoriasRepoProvider = Provider<CategoriaRepository>((ref) {
  return CategoriaRepositoryImpl(dao: ref.watch(categoriasDaoProvider));
});

final tipoLancamentoProvider = StateProvider<TipoLancamento>((ref) {
  return TipoLancamento.despesa;
});

final categoriasPersonalidasProvider = StreamProvider.autoDispose
    .family<List<Categoria>, TipoLancamento>((ref, tipo) {
      final stream = ref.watch(categoriasRepoProvider).watchAtivas();
      return stream.map(
        (categorias) => categorias
            .where((e) => e.tipo.toLowerCase() == tipo.name.toLowerCase())
            .toList(),
      );
    });
