// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_app_version_usecase.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(getAppVersionUsecase)
const getAppVersionUsecaseProvider = GetAppVersionUsecaseProvider._();

final class GetAppVersionUsecaseProvider
    extends
        $FunctionalProvider<
          GetAppVersionUsecase,
          GetAppVersionUsecase,
          GetAppVersionUsecase
        >
    with $Provider<GetAppVersionUsecase> {
  const GetAppVersionUsecaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getAppVersionUsecaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getAppVersionUsecaseHash();

  @$internal
  @override
  $ProviderElement<GetAppVersionUsecase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  GetAppVersionUsecase create(Ref ref) {
    return getAppVersionUsecase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GetAppVersionUsecase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GetAppVersionUsecase>(value),
    );
  }
}

String _$getAppVersionUsecaseHash() =>
    r'87062caee099f1200335eb1ec2708c4a303b071b';
