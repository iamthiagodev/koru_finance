import 'package:koru_finance/core/database/daos/lancamentos_dao.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'lancamento_providers.g.dart';

@riverpod
Future<bool> lancamentoPossuiCategoria(Ref ref, int categoriaId) async {
  final dao = ref.read(lancamentoDaoProvider);

  return dao.possuiLancamentosPorCategoria(categoriaId);
}
