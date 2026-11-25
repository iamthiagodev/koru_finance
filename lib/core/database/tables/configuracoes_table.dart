import 'package:drift/drift.dart';

class ConfiguracoesTable extends Table {
  @override
  String get tableName => 'configuracoes';

  IntColumn get id => integer().autoIncrement()();

  TextColumn get chave => text().unique()(); // NOME DA CONFIGURACAO

  TextColumn get valor => text()(); // VALOR ARMAZENADO
}
