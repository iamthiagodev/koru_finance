import 'package:drift/drift.dart';

mixin TableMixin on Table {
  IntColumn get id => integer().autoIncrement()();

  TextColumn get criadoEm => text()
      .named('criado_em')
      .clientDefault(() => DateTime.now().toUtc().toIso8601String())();
}
