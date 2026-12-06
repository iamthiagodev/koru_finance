import 'package:drift/drift.dart';
import 'package:koru_finance/core/database/database.dart';
import 'package:koru_finance/core/database/tables/lancamentos_table.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'lancamentos_dao.g.dart';

@riverpod
LancamentosDao lancamentoDao(Ref ref) {
  final database = ref.watch(databaseProvider);
  return LancamentosDao(database);
}

@DriftAccessor(tables: [LancamentosTable])
class LancamentosDao extends DatabaseAccessor<AppDatabase>
    with _$LancamentosDaoMixin {
  LancamentosDao(super.attachedDatabase);

  Future<bool> possuiLancamentosPorCategoria(int categoriaId) async {
    final query = (select(lancamentosTable)..where((t) => t.categoriaId.equals(categoriaId)))..limit(1);
    return (await query.get()).isNotEmpty;
  }
}
