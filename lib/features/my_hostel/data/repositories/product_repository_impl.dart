// product_repoitory_impl.dart
import 'package:fpdart/fpdart.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:starterapp/core/errors/exceptions.dart';
import 'package:starterapp/core/errors/failures.dart';
import 'package:starterapp/core/network/network_info.dart';
import 'package:starterapp/features/my_hostel/data/datasources/product_remote_datasource.dart';
import 'package:starterapp/features/my_hostel/domain/entities/category.dart';
import 'package:starterapp/features/my_hostel/domain/entities/product.dart';
import 'package:starterapp/features/my_hostel/domain/repositories/product_repository.dart';

part 'product_repository_impl.g.dart';

class ProductRepositoryImpl implements ProductRepository {
  final ProductRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  ProductRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });

  @override
  Future<Either<Failure, List<Product>>> getProducts() async {
    if (!await networkInfo.isConnected) {
      return left(const NetworkFailure('No internet connection'));
    }

    try {
      final productsModels = await remoteDataSource.fetchProducts();
      final products = productsModels.map((model) => model.toEntity()).toList();
      return right(products);
    } on ServerException catch (e) {
      return left(ServerFailure(e.message, e.statusCode));
    } catch (e) {
      return left(const ServerFailure('An unexpected error occurred'));
    }
  }

  @override
  Future<Either<Failure, Product>> getProductDetails(int productId) async {
    if (!await networkInfo.isConnected) {
      return left(const NetworkFailure('No internet connection'));
    }

    try {
      final productModels = await remoteDataSource.fetchProductDetails(productId);
      final product = productModels.toEntity();
      return right(product);
    } on ServerException catch (e) {
      return left(ServerFailure(e.message, e.statusCode));
    } catch (e) {
      return left(const ServerFailure('An unexpected error occurred'));
    }
  }

  @override
  Future<Either<Failure, List<Category>>> getCategories() async {
    if (!await networkInfo.isConnected) {
      return left(const NetworkFailure('No internet connection'));
    }

    try {
      final categoryModels = await remoteDataSource.fetchCategories();
      final categories = categoryModels.map((model) => model.toEntity()).toList();
      return right(categories);
    } on ServerException catch (e) {
      return left(ServerFailure(e.message, e.statusCode));
    } catch (e) {
      return left(const ServerFailure('An unexpected error occurred'));
    }
  }

  @override
  Future<Either<Failure, List<Product>>> getProductsByCategory(String category) async {
    if (!await networkInfo.isConnected) {
      return left(const NetworkFailure('No internet connection'));
    }

    try {
      final productsModels = await remoteDataSource.fetchProductsByCategory(category);
      final products = productsModels.map((model) => model.toEntity()).toList();
      return right(products);
    } on ServerException catch (e) {
      return left(ServerFailure(e.message, e.statusCode));
    } catch (e) {
      return left(const ServerFailure('An unexpected error occurred'));
    }
  }
}
@riverpod
ProductRepository productRepository(Ref ref) {
  return ProductRepositoryImpl(
    remoteDataSource: ref.watch(productRemoteDataSourceProvider),
    networkInfo: ref.watch(networkInfoProvider),
  );
}
