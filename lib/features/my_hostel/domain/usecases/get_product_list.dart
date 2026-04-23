import 'package:fpdart/fpdart.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:starterapp/core/errors/failures.dart';
import 'package:starterapp/features/my_hostel/data/repositories/product_repository_impl.dart';
import 'package:starterapp/features/my_hostel/domain/entities/product.dart';
import 'package:starterapp/features/my_hostel/domain/repositories/product_repository.dart';

part 'get_product_list.g.dart';

class GetProductListUseCase {
  final ProductRepository repository;

  GetProductListUseCase(this.repository);

  Future<Either<Failure, List<Product>>> call() async {
    return await repository.getProducts();
  }
}


@riverpod
GetProductListUseCase getProductListUseCase(Ref ref) {
  return GetProductListUseCase(ref.watch(productRepositoryProvider));
}
