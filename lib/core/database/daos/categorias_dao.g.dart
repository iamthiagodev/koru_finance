// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'categorias_dao.dart';

// ignore_for_file: type=lint
mixin _$CategoriasDaoMixin on DatabaseAccessor<AppDatabase> {
  $CategoriasTableTable get categoriasTable => attachedDatabase.categoriasTable;
  CategoriasDaoManager get managers => CategoriasDaoManager(this);
}

class CategoriasDaoManager {
  final _$CategoriasDaoMixin _db;
  CategoriasDaoManager(this._db);
  $$CategoriasTableTableTableManager get categoriasTable =>
      $$CategoriasTableTableTableManager(
        _db.attachedDatabase,
        _db.categoriasTable,
      );
}

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(categoriasDao)
final categoriasDaoProvider = CategoriasDaoProvider._();

final class CategoriasDaoProvider
    extends $FunctionalProvider<CategoriasDao, CategoriasDao, CategoriasDao>
    with $Provider<CategoriasDao> {
  CategoriasDaoProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'categoriasDaoProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$categoriasDaoHash();

  @$internal
  @override
  $ProviderElement<CategoriasDao> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  CategoriasDao create(Ref ref) {
    return categoriasDao(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CategoriasDao value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CategoriasDao>(value),
    );
  }
}

String _$categoriasDaoHash() => r'fabd8312bbff054cd3b3878460268c33859c63c2';
