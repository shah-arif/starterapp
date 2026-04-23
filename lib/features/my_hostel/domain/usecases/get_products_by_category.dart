import 'package:fpdart/fpdart.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:starterapp/core/errors/failures.dart';
import 'package:starterapp/features/my_hostel/data/repositories/product_repository_impl.dart';
import 'package:starterapp/features/my_hostel/domain/entities/product.dart';
import 'package:starterapp/features/my_hostel/domain/repositories/product_repository.dart';

part 'get_products_by_category.g.dart';

class GetProductsByCategoryUseCase {
  final ProductRepository repository;

  GetProductsByCategoryUseCase(this.repository);

  Future<Either<Failure, List<Product>>> call(String category) async {
    return await repository.getProductsByCategory(category);
  }
}

@riverpod
GetProductsByCategoryUseCase getProductsByCategoryUseCase(Ref ref) {
  return GetProductsByCategoryUseCase(ref.watch(productRepositoryProvider));
}