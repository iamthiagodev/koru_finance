import 'package:koru_finance/core/database/daos/categorias_dao.dart';
import 'package:koru_finance/features/categorias/data/categoria_repository_impl.dart';
import 'package:koru_finance/features/categorias/domain/categoria.dart';
import 'package:koru_finance/features/categorias/domain/categoria_repository.dart';
import 'package:koru_finance/shared/enums/tipo_lancamento.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'categoria_providers.g.dart';

@riverpod
CategoriaRepository categoriasRepository(Ref ref) {
  return CategoriaRepositoryImpl(dao: ref.watch(categoriasDaoProvider));
}

@riverpod
class TipoLancamentoController extends _$TipoLancamentoController {
  @override
  TipoLancamento build() => TipoLancamento.despesa;

  void setTipo(TipoLancamento novoTipo) {
    state = novoTipo;
  }
}

@riverpod
Stream<List<Categoria>> categoriasPersonalizadas(Ref ref, TipoLancamento tipo) {
  final stream = ref.watch(categoriasRepositoryProvider).watchAtivas();
  return stream.map(
    (categorias) => categorias
        .where((e) => e.tipo.toLowerCase() == tipo.name.toLowerCase())
        .toList(),
  );
}
