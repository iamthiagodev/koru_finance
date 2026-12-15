// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lancamento_pesquisa_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(LancamentoPesquisaController)
final lancamentoPesquisaControllerProvider =
    LancamentoPesquisaControllerProvider._();

final class LancamentoPesquisaControllerProvider
    extends $NotifierProvider<LancamentoPesquisaController, String> {
  LancamentoPesquisaControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'lancamentoPesquisaControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$lancamentoPesquisaControllerHash();

  @$internal
  @override
  LancamentoPesquisaController create() => LancamentoPesquisaController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String>(value),
    );
  }
}

String _$lancamentoPesquisaControllerHash() =>
    r'358ed9d21129720ab5791fdbd9397ca03cb6b982';

abstract class _$LancamentoPesquisaController extends $Notifier<String> {
  String build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<String, String>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<String, String>,
              String,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
