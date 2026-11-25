import 'package:drift/drift.dart';
import 'package:koru_finance/core/database/tables/table_mixin.dart';

class CategoriasTable extends Table with TableMixin {
  @override
  String get tableName => 'categorias';

  TextColumn get nome => text()();

  late final TextColumn tipo = text().check(
    tipo.isIn(['RECEITA', 'DESPESA']),
  )(); // RECEITA ou DESPESA

  TextColumn get icone => text().nullable()();
  TextColumn get cor => text().nullable()();
  BoolColumn get ativa => boolean().clientDefault(() => true)();
}
