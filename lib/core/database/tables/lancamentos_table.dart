import 'package:drift/drift.dart';
import 'package:koru_finance/core/database/tables/categorias_table.dart';
import 'package:koru_finance/core/database/tables/table_mixin.dart';

@TableIndex(name: 'idx_lancamentos_data', columns: {#data})
@TableIndex(name: 'idx_lancamentos_categoria', columns: {#categoriaId})
class LancamentosTable extends Table with TableMixin {
  @override
  String get tableName => 'lancamentos';

  IntColumn get categoriaId =>
      integer().named('categoria_id').references(CategoriasTable, #id)();

  TextColumn get descricao => text()();

  late final TextColumn tipo = text().check(
    tipo.isIn(['RECEITA', 'DESPESA']),
  )();

  late final IntColumn valorCentavos = integer()
      .named('valor_centavos')
      .check(valorCentavos.isBiggerThanValue(0))();

  TextColumn get data => text()(); // Data da movimentação
  TextColumn get observacao => text().nullable()();

  TextColumn get atualizadoEm => text().named('atualizado_em').nullable()();
}
