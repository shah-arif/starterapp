// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_product_list.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(getProductListUseCase)
const getProductListUseCaseProvider = GetProductListUseCaseProvider._();

final class GetProductListUseCaseProvider
    extends
        $FunctionalProvider<
          GetProductListUseCase,
          GetProductListUseCase,
          GetProductListUseCase
        >
    with $Provider<GetProductListUseCase> {
  const GetProductListUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getProductListUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getProductListUseCaseHash();

  @$internal
  @override
  $ProviderElement<GetProductListUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  GetProductListUseCase create(Ref ref) {
    return getProductListUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GetProductListUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GetProductListUseCase>(value),
    );
  }
}

String _$getProductListUseCaseHash() =>
    r'c6edc8a2efd501675bc9c1f59dcdd633c33e87ab';
