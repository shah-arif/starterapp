import 'package:fpdart/fpdart.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:starterapp/core/errors/failures.dart';
import 'package:starterapp/features/my_hostel/data/repositories/product_repository_impl.dart';
import 'package:starterapp/features/my_hostel/domain/entities/category.dart';
import 'package:starterapp/features/my_hostel/domain/repositories/product_repository.dart';

part 'get_categories.g.dart';

class GetCategoriesUseCase {
  final ProductRepository repository;

  GetCategoriesUseCase(this.repository);

  Future<Either<Failure, List<Category>>> call() async {
    return await repository.getCategories();
  }
}

@riverpod
GetCategoriesUseCase getCategoriesUseCase(Ref ref) {
  return GetCategoriesUseCase(ref.watch(productRepositoryProvider));
}