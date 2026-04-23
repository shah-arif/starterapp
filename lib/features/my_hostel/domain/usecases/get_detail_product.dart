import 'package:fpdart/fpdart.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:starterapp/core/errors/failures.dart';
import 'package:starterapp/features/my_hostel/data/repositories/product_repository_impl.dart';
import 'package:starterapp/features/my_hostel/domain/entities/product.dart';
import 'package:starterapp/features/my_hostel/domain/repositories/product_repository.dart';

part 'get_detail_product.g.dart';

/// Separate use case for getting product details (Single Responsibility Principle)
class GetProductDetailsUseCase {
  final ProductRepository repository;

  GetProductDetailsUseCase(this.repository);

  /// Get product details by ID - returns entity
  Future<Either<Failure, Product>> call(int productId) async {
    return await repository.getProductDetails(productId);
  }
}

@riverpod
GetProductDetailsUseCase getProductDetailsUseCase(Ref ref) {
  return GetProductDetailsUseCase(ref.watch(productRepositoryProvider));
}
