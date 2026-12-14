// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lancamento_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(lancamentoRepository)
final lancamentoRepositoryProvider = LancamentoRepositoryProvider._();

final class LancamentoRepositoryProvider
    extends
        $FunctionalProvider<
          LancamentoRepository,
          LancamentoRepository,
          LancamentoRepository
        >
    with $Provider<LancamentoRepository> {
  LancamentoRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'lancamentoRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$lancamentoRepositoryHash();

  @$internal
  @override
  $ProviderElement<LancamentoRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  LancamentoRepository create(Ref ref) {
    return lancamentoRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LancamentoRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<LancamentoRepository>(value),
    );
  }
}

String _$lancamentoRepositoryHash() =>
    r'b435290662df47c3d4c4cb50c723778eee036030';

@ProviderFor(lancamentoPossuiCategoria)
final lancamentoPossuiCategoriaProvider = LancamentoPossuiCategoriaFamily._();

final class LancamentoPossuiCategoriaProvider
    extends $FunctionalProvider<AsyncValue<bool>, bool, FutureOr<bool>>
    with $FutureModifier<bool>, $FutureProvider<bool> {
  LancamentoPossuiCategoriaProvider._({
    required LancamentoPossuiCategoriaFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'lancamentoPossuiCategoriaProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$lancamentoPossuiCategoriaHash();

  @override
  String toString() {
    return r'lancamentoPossuiCategoriaProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<bool> create(Ref ref) {
    final argument = this.argument as int;
    return lancamentoPossuiCategoria(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is LancamentoPossuiCategoriaProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$lancamentoPossuiCategoriaHash() =>
    r'3295412dd45e6e0357cf9034897221805ad1e996';

final class LancamentoPossuiCategoriaFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<bool>, int> {
  LancamentoPossuiCategoriaFamily._()
    : super(
        retry: null,
        name: r'lancamentoPossuiCategoriaProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  LancamentoPossuiCategoriaProvider call(int categoriaId) =>
      LancamentoPossuiCategoriaProvider._(argument: categoriaId, from: this);

  @override
  String toString() => r'lancamentoPossuiCategoriaProvider';
}
