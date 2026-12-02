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

@ProviderFor(categoriasPersonalizadas)
final categoriasPersonalizadasProvider = CategoriasPersonalizadasFamily._();

final class CategoriasPersonalizadasProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Categoria>>,
          List<Categoria>,
          Stream<List<Categoria>>
        >
    with $FutureModifier<List<Categoria>>, $StreamProvider<List<Categoria>> {
  CategoriasPersonalizadasProvider._({
    required CategoriasPersonalizadasFamily super.from,
    required TipoLancamento super.argument,
  }) : super(
         retry: null,
         name: r'categoriasPersonalizadasProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$categoriasPersonalizadasHash();

  @override
  String toString() {
    return r'categoriasPersonalizadasProvider'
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
    return categoriasPersonalizadas(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is CategoriasPersonalizadasProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$categoriasPersonalizadasHash() =>
    r'8198999b63c6ceb82fecaebbd8be1c674eddcb0d';

final class CategoriasPersonalizadasFamily extends $Family
    with $FunctionalFamilyOverride<Stream<List<Categoria>>, TipoLancamento> {
  CategoriasPersonalizadasFamily._()
    : super(
        retry: null,
        name: r'categoriasPersonalizadasProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  CategoriasPersonalizadasProvider call(TipoLancamento tipo) =>
      CategoriasPersonalizadasProvider._(argument: tipo, from: this);

  @override
  String toString() => r'categoriasPersonalizadasProvider';
}
