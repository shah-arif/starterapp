// product_repository.dart
import 'package:fpdart/fpdart.dart';
import 'package:starterapp/core/errors/failures.dart';
import 'package:starterapp/features/my_hostel/domain/entities/category.dart';
import 'package:starterapp/features/my_hostel/domain/entities/product.dart';

abstract class ProductRepository {
  Future<Either<Failure, List<Product>>> getProducts();
  Future<Either<Failure, Product>> getProductDetails(int productId);

  Future<Either<Failure, List<Category>>> getCategories();
  Future<Either<Failure, List<Product>>> getProductsByCategory(String category);
}