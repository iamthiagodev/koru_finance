import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:koru_finance/core/database/tables/categorias_table.dart';
import 'package:koru_finance/core/database/tables/configuracoes_table.dart';
import 'package:koru_finance/core/database/tables/contas_pagar_table.dart';
import 'package:koru_finance/core/database/tables/contas_recorrentes_table.dart';
import 'package:koru_finance/core/database/tables/lancamentos_table.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

part 'database.g.dart';

@DriftDatabase(
  tables: [
    CategoriasTable,
    LancamentosTable,
    ContasPagarTable,
    ConfiguracoesTable,
    ContasRecorrentesTable,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'db.sqlite'));
    return NativeDatabase.createBackgroundConnection(file);
  });
}

final databaseProvider = Provider<AppDatabase>((ref) {
  final database = AppDatabase();

  ref.onDispose(database.close);

  return database;
});
