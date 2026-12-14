// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cadastro_lancamento_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(CadastroLancamentoController)
final cadastroLancamentoControllerProvider =
    CadastroLancamentoControllerFamily._();

final class CadastroLancamentoControllerProvider
    extends
        $NotifierProvider<
          CadastroLancamentoController,
          CadastroLancamentoState
        > {
  CadastroLancamentoControllerProvider._({
    required CadastroLancamentoControllerFamily super.from,
    required int? super.argument,
  }) : super(
         retry: null,
         name: r'cadastroLancamentoControllerProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$cadastroLancamentoControllerHash();

  @override
  String toString() {
    return r'cadastroLancamentoControllerProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  CadastroLancamentoController create() => CadastroLancamentoController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CadastroLancamentoState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CadastroLancamentoState>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is CadastroLancamentoControllerProvider &&
        other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$cadastroLancamentoControllerHash() =>
    r'57ffde3b6959ede877d8d654fa47e6552ff31aa6';

final class CadastroLancamentoControllerFamily extends $Family
    with
        $ClassFamilyOverride<
          CadastroLancamentoController,
          CadastroLancamentoState,
          CadastroLancamentoState,
          CadastroLancamentoState,
          int?
        > {
  CadastroLancamentoControllerFamily._()
    : super(
        retry: null,
        name: r'cadastroLancamentoControllerProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  CadastroLancamentoControllerProvider call({int? id}) =>
      CadastroLancamentoControllerProvider._(argument: id, from: this);

  @override
  String toString() => r'cadastroLancamentoControllerProvider';
}

abstract class _$CadastroLancamentoController
    extends $Notifier<CadastroLancamentoState> {
  late final _$args = ref.$arg as int?;
  int? get id => _$args;

  CadastroLancamentoState build({int? id});
  @$mustCallSuper
  @override
  void runBuild() {
    final ref =
        this.ref as $Ref<CadastroLancamentoState, CadastroLancamentoState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<CadastroLancamentoState, CadastroLancamentoState>,
              CadastroLancamentoState,
              Object?,
              Object?
            >;
    element.handleCreate(ref, () => build(id: _$args));
  }
}
