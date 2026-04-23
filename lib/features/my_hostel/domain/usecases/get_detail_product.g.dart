// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_detail_product.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(getProductDetailsUseCase)
const getProductDetailsUseCaseProvider = GetProductDetailsUseCaseProvider._();

final class GetProductDetailsUseCaseProvider
    extends
        $FunctionalProvider<
          GetProductDetailsUseCase,
          GetProductDetailsUseCase,
          GetProductDetailsUseCase
        >
    with $Provider<GetProductDetailsUseCase> {
  const GetProductDetailsUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getProductDetailsUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getProductDetailsUseCaseHash();

  @$internal
  @override
  $ProviderElement<GetProductDetailsUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  GetProductDetailsUseCase create(Ref ref) {
    return getProductDetailsUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GetProductDetailsUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GetProductDetailsUseCase>(value),
    );
  }
}

String _$getProductDetailsUseCaseHash() =>
    r'dd1a385990173cb5ca10e60948da4630c6e0ddd0';
