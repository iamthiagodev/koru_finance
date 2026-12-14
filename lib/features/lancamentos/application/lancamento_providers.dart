import 'package:koru_finance/core/database/daos/lancamentos_dao.dart';
import 'package:koru_finance/features/lancamentos/data/lancamento_repository_impl.dart';
import 'package:koru_finance/features/lancamentos/domain/lancamento_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'lancamento_providers.g.dart';

@riverpod
LancamentoRepository lancamentoRepository(Ref ref) {
  return LancamentoRepositoryImpl(dao: ref.watch(lancamentoDaoProvider));
}

@riverpod
Future<bool> lancamentoPossuiCategoria(Ref ref, int categoriaId) async {
  final dao = ref.read(lancamentoDaoProvider);

  return dao.possuiLancamentosPorCategoria(categoriaId);
}
