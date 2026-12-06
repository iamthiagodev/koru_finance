// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'categoria_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(categoriasRepository)
final categoriasRepositoryProvider = CategoriasRepositoryProvider._();

final class CategoriasRepositoryProvider
    extends
        $FunctionalProvider<
          CategoriaRepository,
          CategoriaRepository,
          CategoriaRepository
        >
    with $Provider<CategoriaRepository> {
  CategoriasRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'categoriasRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$categoriasRepositoryHash();

  @$internal
  @override
  $ProviderElement<CategoriaRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  CategoriaRepository create(Ref ref) {
    return categoriasRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CategoriaRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CategoriaRepository>(value),
    );
  }
}

String _$categoriasRepositoryHash() =>
    r'91dbbed1b38352325bcafe84116aa23f8e0c0d72';

@ProviderFor(TipoLancamentoController)
final tipoLancamentoControllerProvider = TipoLancamentoControllerProvider._();

final class TipoLancamentoControllerProvider
    extends $NotifierProvider<TipoLancamentoController, TipoLancamento> {
  TipoLancamentoControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'tipoLancamentoControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$tipoLancamentoControllerHash();

  @$internal
  @override
  TipoLancamentoController create() => TipoLancamentoController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(TipoLancamento value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<TipoLancamento>(value),
    );
  }
}

String _$tipoLancamentoControllerHash() =>
    r'f8115080b09d219f2a23b7c964f05193c7f47a8a';

abstract class _$TipoLancamentoController extends $Notifier<TipoLancamento> {
  TipoLancamento build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<TipoLancamento, TipoLancamento>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<TipoLancamento, TipoLancamento>,
              TipoLancamento,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

@ProviderFor(categoriasFiltradas)
final categoriasFiltradasProvider = CategoriasFiltradasFamily._();

final class CategoriasFiltradasProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Categoria>>,
          List<Categoria>,
          Stream<List<Categoria>>
        >
    with $FutureModifier<List<Categoria>>, $StreamProvider<List<Categoria>> {
  CategoriasFiltradasProvider._({
    required CategoriasFiltradasFamily super.from,
    required TipoLancamento super.argument,
  }) : super(
         retry: null,
         name: r'categoriasFiltradasProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$categoriasFiltradasHash();

  @override
  String toString() {
    return r'categoriasFiltradasProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<List<Categoria>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<Categoria>> create(Ref ref) {
    final argument = this.argument as TipoLancamento;
    return categoriasFiltradas(ref, tipo: argument);
  }

  @override
  bool operator ==(Object other) {
    return other is CategoriasFiltradasProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$categoriasFiltradasHash() =>
    r'd2052b6964ee885f574a1dcdac3790f7d56a17ab';

final class CategoriasFiltradasFamily extends $Family
    with $FunctionalFamilyOverride<Stream<List<Categoria>>, TipoLancamento> {
  CategoriasFiltradasFamily._()
    : super(
        retry: null,
        name: r'categoriasFiltradasProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  CategoriasFiltradasProvider call({required TipoLancamento tipo}) =>
      CategoriasFiltradasProvider._(argument: tipo, from: this);

  @override
  String toString() => r'categoriasFiltradasProvider';
}
