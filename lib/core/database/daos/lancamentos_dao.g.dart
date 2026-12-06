// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lancamentos_dao.dart';

// ignore_for_file: type=lint
mixin _$LancamentosDaoMixin on DatabaseAccessor<AppDatabase> {
  $CategoriasTableTable get categoriasTable => attachedDatabase.categoriasTable;
  $LancamentosTableTable get lancamentosTable =>
      attachedDatabase.lancamentosTable;
  LancamentosDaoManager get managers => LancamentosDaoManager(this);
}

class LancamentosDaoManager {
  final _$LancamentosDaoMixin _db;
  LancamentosDaoManager(this._db);
  $$CategoriasTableTableTableManager get categoriasTable =>
      $$CategoriasTableTableTableManager(
        _db.attachedDatabase,
        _db.categoriasTable,
      );
  $$LancamentosTableTableTableManager get lancamentosTable =>
      $$LancamentosTableTableTableManager(
        _db.attachedDatabase,
        _db.lancamentosTable,
      );
}

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(lancamentoDao)
final lancamentoDaoProvider = LancamentoDaoProvider._();

final class LancamentoDaoProvider
    extends $FunctionalProvider<LancamentosDao, LancamentosDao, LancamentosDao>
    with $Provider<LancamentosDao> {
  LancamentoDaoProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'lancamentoDaoProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$lancamentoDaoHash();

  @$internal
  @override
  $ProviderElement<LancamentosDao> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  LancamentosDao create(Ref ref) {
    return lancamentoDao(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LancamentosDao value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<LancamentosDao>(value),
    );
  }
}

String _$lancamentoDaoHash() => r'283bdaef96cfabdbcfbce42c33c67de3f9f5b039';
