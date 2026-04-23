// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_filter_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ProductFilter)
const productFilterProvider = ProductFilterProvider._();

final class ProductFilterProvider
    extends $NotifierProvider<ProductFilter, ProductFilters> {
  const ProductFilterProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'productFilterProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$productFilterHash();

  @$internal
  @override
  ProductFilter create() => ProductFilter();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ProductFilters value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ProductFilters>(value),
    );
  }
}

String _$productFilterHash() => r'5a8f81f6e2d9e2b4fe0b2478c9fe698f72d83e29';

abstract class _$ProductFilter extends $Notifier<ProductFilters> {
  ProductFilters build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<ProductFilters, ProductFilters>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ProductFilters, ProductFilters>,
              ProductFilters,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
