import 'package:drift/drift.dart';
import 'package:koru_finance/core/database/tables/categorias_table.dart';
import 'package:koru_finance/core/database/tables/table_mixin.dart';

class ContasRecorrentesTable extends Table with TableMixin {
  @override
  String get tableName => 'contas_recorrentes';

  IntColumn get categoriaId =>
      integer().named('categoria_id').references(CategoriasTable, #id)();

  TextColumn get descricao => text()();

  late final IntColumn valorCentavos = integer()
      .named('valor_centavos')
      .check(valorCentavos.isBiggerThanValue(0))();

  late final TextColumn frequencia = text().check(
    frequencia.isIn(['MENSAL', 'ANUAL']),
  )();

  late final IntColumn diaVencimento = integer()
      .named('dia_vencimento')
      .check(
        diaVencimento.isBiggerOrEqualValue(1) &
            diaVencimento.isSmallerOrEqualValue(31),
      )();

  TextColumn get dataInicio => text().named('data_inicio')();

  TextColumn get dataFim => text().named('data_fim').nullable()();

  BoolColumn get ativo => boolean().clientDefault(() => true)();
}
