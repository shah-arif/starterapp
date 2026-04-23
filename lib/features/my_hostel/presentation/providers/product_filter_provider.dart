import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'product_filter_provider.g.dart';

/// State for product filters
class ProductFilters {
  final String? selectedCategory;
  final double? minPrice;
  final double? maxPrice;
  final double? minRating;
  final String sortBy; // 'price_asc', 'price_desc', 'rating', 'name'

  const ProductFilters({
    this.selectedCategory,
    this.minPrice,
    this.maxPrice,
    this.minRating,
    this.sortBy = 'name',
  });

  ProductFilters copyWith({
    String? selectedCategory,
    double? minPrice,
    double? maxPrice,
    double? minRating,
    String? sortBy,
  }) {
    return ProductFilters(
      selectedCategory: selectedCategory ?? this.selectedCategory,
      minPrice: minPrice ?? this.minPrice,
      maxPrice: maxPrice ?? this.maxPrice,
      minRating: minRating ?? this.minRating,
      sortBy: sortBy ?? this.sortBy,
    );
  }

  bool get hasActiveFilters =>
      selectedCategory != null ||
      minPrice != null ||
      maxPrice != null ||
      minRating != null;
}

@riverpod
class ProductFilter extends _$ProductFilter {
  @override
  ProductFilters build() {
    return const ProductFilters();
  }

  void setCategory(String? category) {
    state = state.copyWith(selectedCategory: category);
  }

  void setPriceRange(double? min, double? max) {
    state = state.copyWith(minPrice: min, maxPrice: max);
  }

  void setMinRating(double? rating) {
    state = state.copyWith(minRating: rating);
  }

  void setSortBy(String sortBy) {
    state = state.copyWith(sortBy: sortBy);
  }

  void clearFilters() {
    state = const ProductFilters();
  }
}