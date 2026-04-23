// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_update_remote_datasource_impl.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(appUpdateRemoteDatasource)
const appUpdateRemoteDatasourceProvider = AppUpdateRemoteDatasourceProvider._();

final class AppUpdateRemoteDatasourceProvider
    extends
        $FunctionalProvider<
          AppUpdateRemoteDatasource,
          AppUpdateRemoteDatasource,
          AppUpdateRemoteDatasource
        >
    with $Provider<AppUpdateRemoteDatasource> {
  const AppUpdateRemoteDatasourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appUpdateRemoteDatasourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appUpdateRemoteDatasourceHash();

  @$internal
  @override
  $ProviderElement<AppUpdateRemoteDatasource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AppUpdateRemoteDatasource create(Ref ref) {
    return appUpdateRemoteDatasource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AppUpdateRemoteDatasource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AppUpdateRemoteDatasource>(value),
    );
  }
}

String _$appUpdateRemoteDatasourceHash() =>
    r'4125b4f427575300aee0f6bac297295e7fb0899e';
