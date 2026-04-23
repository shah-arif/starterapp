// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_products_by_category.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(getProductsByCategoryUseCase)
const getProductsByCategoryUseCaseProvider =
    GetProductsByCategoryUseCaseProvider._();

final class GetProductsByCategoryUseCaseProvider
    extends
        $FunctionalProvider<
          GetProductsByCategoryUseCase,
          GetProductsByCategoryUseCase,
          GetProductsByCategoryUseCase
        >
    with $Provider<GetProductsByCategoryUseCase> {
  const GetProductsByCategoryUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getProductsByCategoryUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getProductsByCategoryUseCaseHash();

  @$internal
  @override
  $ProviderElement<GetProductsByCategoryUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  GetProductsByCategoryUseCase create(Ref ref) {
    return getProductsByCategoryUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GetProductsByCategoryUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GetProductsByCategoryUseCase>(value),
    );
  }
}

String _$getProductsByCategoryUseCaseHash() =>
    r'd81ea3c1345672052c47e4e33e7abaaab04889a9';
