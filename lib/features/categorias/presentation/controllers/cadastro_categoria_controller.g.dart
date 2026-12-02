// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cadastro_categoria_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(CadastroCategoriaController)
final cadastroCategoriaControllerProvider =
    CadastroCategoriaControllerFamily._();

final class CadastroCategoriaControllerProvider
    extends
        $NotifierProvider<CadastroCategoriaController, CadastroCategoriaState> {
  CadastroCategoriaControllerProvider._({
    required CadastroCategoriaControllerFamily super.from,
    required int? super.argument,
  }) : super(
         retry: null,
         name: r'cadastroCategoriaControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$cadastroCategoriaControllerHash();

  @override
  String toString() {
    return r'cadastroCategoriaControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  CadastroCategoriaController create() => CadastroCategoriaController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CadastroCategoriaState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CadastroCategoriaState>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is CadastroCategoriaControllerProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$cadastroCategoriaControllerHash() =>
    r'4fac5797fea0ea84e8eda094e7778ada080819a5';

final class CadastroCategoriaControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          CadastroCategoriaController,
          CadastroCategoriaState,
          CadastroCategoriaState,
          CadastroCategoriaState,
          int?
        > {
  CadastroCategoriaControllerFamily._()
    : super(
        retry: null,
        name: r'cadastroCategoriaControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  CadastroCategoriaControllerProvider call({int? id}) =>
      CadastroCategoriaControllerProvider._(argument: id, from: this);

  @override
  String toString() => r'cadastroCategoriaControllerProvider';
}

abstract class _$CadastroCategoriaController
    extends $Notifier<CadastroCategoriaState> {
  late final _$args = ref.$arg as int?;
  int? get id => _$args;

  CadastroCategoriaState build({int? id});
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref as $Ref<CadastroCategoriaState, CadastroCategoriaState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<CadastroCategoriaState, CadastroCategoriaState>,
              CadastroCategoriaState,
              Object?,
              Object?
            >;
    element.handleCreate(ref, () => build(id: _$args));
  }
}
