// product_provider.dart
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:starterapp/core/errors/failures.dart';
import 'package:starterapp/features/my_hostel/domain/entities/product.dart';
import 'package:starterapp/features/my_hostel/domain/usecases/get_detail_product.dart';
import 'package:starterapp/features/my_hostel/domain/usecases/get_product_list.dart';

part 'product_provider.g.dart';

@riverpod
class ProductList extends _$ProductList {
  @override
  Future<List<Product>> build() async {
    return await _fetchProducts();
  }

  Future<List<Product>> _fetchProducts() async {
    final useCase = ref.read(getProductListUseCaseProvider);
    final result = await useCase();

    return result.fold(
      (failure) => throw _mapFailureToException(failure),
      (products) => products,
    );
  }

  Exception _mapFailureToException(Failure failure) {
    if (failure is NetworkFailure) {
      return Exception('No internet connection');
    } else if (failure is ServerFailure) {
      return Exception(failure.message);
    }
    return Exception('An unexpected error occurred');
  }
}

// Provider for product details
@riverpod
class ProductDetail extends _$ProductDetail {
  @override
  Future<Product?> build(int productId) async {
    return await _fetchProductDetail(productId);
  }

  Future<Product?> _fetchProductDetail(int productId) async {
    final useCase = ref.read(getProductDetailsUseCaseProvider);
    final result = await useCase.call(productId);

    return result.fold(
      (failure) => throw _mapFailureToException(failure),
      (product) => product,
    );
  }

  Exception _mapFailureToException(Failure failure) {
    if (failure is NetworkFailure) {
      return Exception('No internet connection');
    } else if (failure is ServerFailure) {
      return Exception(failure.message);
    }
    return Exception('An unexpected error occurred');
  }
}
