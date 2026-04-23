import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:starterapp/core/errors/failures.dart';
import 'package:starterapp/features/my_hostel/domain/entities/category.dart';
import 'package:starterapp/features/my_hostel/domain/usecases/get_categories.dart';

part 'category_provider.g.dart';

@riverpod
class CategoryList extends _$CategoryList {
  @override
  Future<List<Category>> build() async {
    return await _fetchCategories();
  }

  Future<List<Category>> _fetchCategories() async {
    final useCase = ref.read(getCategoriesUseCaseProvider);
    final result = await useCase();

    return result.fold(
      (failure) => throw _mapFailureToException(failure),
      (categories) => categories,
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