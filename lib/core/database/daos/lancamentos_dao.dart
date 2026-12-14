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
    final query = (select(
      lancamentosTable,
    )..where((t) => t.categoriaId.equals(categoriaId)))..limit(1);
    return (await query.get()).isNotEmpty;
  }

  Stream<List<LancamentosTableData>> watchPesquisarLancamentos({
    required String termo,
  }) {
    final query = select(lancamentosTable);

    if (termo.isNotEmpty) {
      query.where((t) => t.descricao.like('%${termo.trim()}%'));
    }

    query.orderBy([(t) => OrderingTerm.desc(t.data)]);

    return query.watch();
  }

  Future<LancamentosTableData?> buscarPorId(int id) {
    return (select(
      lancamentosTable,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
  }

  Future<int> inserir({
    required int categoriaId,
    required String descricao,
    required String tipo,
    required int valorCentavos,
    required String data,
    String? observacao,
  }) {
    return into(lancamentosTable).insert(
      LancamentosTableCompanion.insert(
        categoriaId: categoriaId,
        descricao: descricao,
        tipo: tipo,
        valorCentavos: valorCentavos,
        data: data,
        observacao: Value(observacao),
      ),
    );
  }

  Future<int> atualizar({
    required int id,
    required int categoriaId,
    required String descricao,
    required String tipo,
    required int valorCentavos,
    required String data,
    String? observacao,
  }) {
    return (update(lancamentosTable)..where((t) => t.id.equals(id))).write(
      LancamentosTableCompanion(
        categoriaId: Value(categoriaId),
        descricao: Value(descricao),
        tipo: Value(tipo),
        valorCentavos: Value(valorCentavos),
        data: Value(data),
        observacao: Value(observacao),
        atualizadoEm: Value(DateTime.now().toUtc().toIso8601String()),
      ),
    );
  }

  Future<int> deletar(int id) {
    return (delete(lancamentosTable)..where((t) => t.id.equals(id))).go();
  }
}
