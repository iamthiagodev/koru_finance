// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'categoria_pesquisa_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(CategoriaPesquisaController)
final categoriaPesquisaControllerProvider =
    CategoriaPesquisaControllerProvider._();

final class CategoriaPesquisaControllerProvider
    extends $NotifierProvider<CategoriaPesquisaController, String> {
  CategoriaPesquisaControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'categoriaPesquisaControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$categoriaPesquisaControllerHash();

  @$internal
  @override
  CategoriaPesquisaController create() => CategoriaPesquisaController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String>(value),
    );
  }
}

String _$categoriaPesquisaControllerHash() =>
    r'a8defe987e544bdc94c56134843072eaca6d5dcf';

abstract class _$CategoriaPesquisaController extends $Notifier<String> {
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
