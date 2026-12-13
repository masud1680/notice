// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'api_mode_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ApiModeController)
final apiModeControllerProvider = ApiModeControllerProvider._();

final class ApiModeControllerProvider
    extends $NotifierProvider<ApiModeController, ApiMode> {
  ApiModeControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'apiModeControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$apiModeControllerHash();

  @$internal
  @override
  ApiModeController create() => ApiModeController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ApiMode value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ApiMode>(value),
    );
  }
}

String _$apiModeControllerHash() => r'83f2952b02c9c83b0e1ef57df5e14b88dfdc874e';

abstract class _$ApiModeController extends $Notifier<ApiMode> {
  ApiMode build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<ApiMode, ApiMode>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ApiMode, ApiMode>,
              ApiMode,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
