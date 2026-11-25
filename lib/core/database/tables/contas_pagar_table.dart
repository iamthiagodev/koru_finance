import 'package:drift/drift.dart';
import 'package:koru_finance/core/database/tables/categorias_table.dart';
import 'package:koru_finance/core/database/tables/contas_recorrentes_table.dart';
import 'package:koru_finance/core/database/tables/lancamentos_table.dart';
import 'package:koru_finance/core/database/tables/table_mixin.dart';

@TableIndex(name: 'idx_contas_vencimento', columns: {#dataVencimento})
@TableIndex(name: 'idx_contas_situacao', columns: {#situacao})
class ContasPagarTable extends Table with TableMixin {
  @override
  String get tableName => 'contas_pagar';

  IntColumn get categoriaId =>
      integer().named('categoria_id').references(CategoriasTable, #id)();

  IntColumn get lancamentoId => integer()
      .named('lancamento_id')
      .nullable()
      .unique()
      .references(LancamentosTable, #id)();

  IntColumn get contaRecorrenteId => integer()
      .named('conta_recorrente_id')
      .nullable()
      .references(ContasRecorrentesTable, #id)();

  TextColumn get descricao => text()();

  late final IntColumn valorCentavos = integer()
      .named('valor_centavos')
      .check(valorCentavos.isBiggerThanValue(0))();

  TextColumn get dataVencimento => text().named('data_vencimento')();

  late final TextColumn situacao = text()
      .check(situacao.isIn(['PENDENTE', 'PAGA', 'CANCELADA']))
      .clientDefault(() => 'PENDENTE')();

  TextColumn get dataPagamento => text().named('data_pagamento').nullable()();

  TextColumn get observacao => text().nullable()();

  TextColumn get atualizadoEm => text().named('atualizado_em').nullable()();
}
