import 'package:drift/drift.dart';
import 'package:koru_finance/core/database/database.dart';
import 'package:koru_finance/core/database/tables/categorias_table.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'categorias_dao.g.dart';

@riverpod
CategoriasDao categoriasDao(Ref ref) {
  final database = ref.watch(databaseProvider);
  return CategoriasDao(database);
}

@DriftAccessor(tables: [CategoriasTable])
class CategoriasDao extends DatabaseAccessor<AppDatabase>
    with _$CategoriasDaoMixin {
  CategoriasDao(super.attachedDatabase);

  Future<List<CategoriasTableData>> listarTodas() {
    return select(categoriasTable).get();
  }

  Future<List<CategoriasTableData>> listarAtivas() {
    return (select(categoriasTable)
          ..where((c) => c.ativa.equals(true))
          ..orderBy([(c) => OrderingTerm.asc(c.nome)]))
        .get();
  }

  Stream<List<CategoriasTableData>> watchPesquisarAtivas({
    required String termo,
  }) {
    final query = select(categoriasTable)..where((t) => t.ativa.equals(true));

    if (termo.isNotEmpty) {
      query.where((t) => t.nome.like('%${termo.trim()}%'));
    }

    query.orderBy([(t) => OrderingTerm.asc(t.nome)]);

    return query.watch();
  }

  Future<CategoriasTableData?> buscarPorId(int id) {
    return (select(
      categoriasTable,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
  }

  Future<int> inserir({
    required String nome,
    required String tipo,
    String? icone,
    String? cor,
  }) {
    return into(categoriasTable).insert(
      CategoriasTableCompanion.insert(
        nome: nome,
        tipo: tipo,
        icone: Value(icone),
        cor: Value(cor),
      ),
    );
  }

  Future<int> atualizar({
    required int id,
    required String nome,
    required String tipo,
    String? icone,
    String? cor,
  }) {
    return (update(categoriasTable)..where((t) => t.id.equals(id))).write(
      CategoriasTableCompanion(
        nome: Value(nome),
        tipo: Value(tipo),
        icone: Value(icone),
        cor: Value(cor),
      ),
    );
  }

  Future<int> deletar(int id) {
    return (delete(categoriasTable)..where((t) => t.id.equals(id))).go();
  }

  Future<int> desativar(int id) {
    return (update(categoriasTable)..where((t) => t.id.equals(id))).write(
      const CategoriasTableCompanion(ativa: Value(false)),
    );
  }

  Future<int> ativar(int id) {
    return (update(categoriasTable)..where((t) => t.id.equals(id))).write(
      const CategoriasTableCompanion(ativa: Value(true)),
    );
  }
}
