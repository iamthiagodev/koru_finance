// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'filtro_tipo_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(FiltroTipoController)
final filtroTipoControllerProvider = FiltroTipoControllerProvider._();

final class FiltroTipoControllerProvider
    extends $NotifierProvider<FiltroTipoController, FiltroTipo> {
  FiltroTipoControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'filtroTipoControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$filtroTipoControllerHash();

  @$internal
  @override
  FiltroTipoController create() => FiltroTipoController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FiltroTipo value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FiltroTipo>(value),
    );
  }
}

String _$filtroTipoControllerHash() =>
    r'99fcb20f0dcc68b263cc18e1e09ee6ef7f8f9a69';

abstract class _$FiltroTipoController extends $Notifier<FiltroTipo> {
  FiltroTipo build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<FiltroTipo, FiltroTipo>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<FiltroTipo, FiltroTipo>,
              FiltroTipo,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
