// product_remote_datasource.dart

import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:starterapp/core/constants/api_constants.dart';
import 'package:starterapp/core/errors/exceptions.dart';
import 'package:starterapp/core/network/dio_client.dart';
import 'package:starterapp/features/my_hostel/data/models/category_model.dart';
import 'package:starterapp/features/my_hostel/data/models/product_model.dart';

part 'product_remote_datasource.g.dart';

abstract class ProductRemoteDataSource {
  Future<List<ProductModel>> fetchProducts();
  Future<ProductModel> fetchProductDetails(int productId);
  Future<List<CategoryModel>> fetchCategories();
  Future<List<ProductModel>> fetchProductsByCategory(String category);
}

class ProductRemoteDataSourceImpl implements ProductRemoteDataSource {
  final DioClient dioClient;

  ProductRemoteDataSourceImpl(this.dioClient);

  @override
  Future<List<ProductModel>> fetchProducts() async {
    try {
      final response = await dioClient.get('https://fakestoreapi.com/products');
      final List<dynamic> data = response.data;
      return data.map((json) => ProductModel.fromJson(json)).toList();
    } on DioException catch (e) {
      throw ServerException(
        e.response?.data['message'] ?? 'Failed to fetch products',
        e.response?.statusCode,
      );
    }
  }

  @override
  Future<ProductModel> fetchProductDetails(int productId) async {
    try {
      final response = await dioClient.get(
        '${ApiConstants.products}/$productId',
      );
      return ProductModel.fromJson(response.data);
    } on DioException catch (e) {
      throw ServerException(
        e.response?.data['message'] ?? 'Failed to fetch product details',
        e.response?.statusCode,
      );
    }
  }

   @override
  Future<List<CategoryModel>> fetchCategories() async {
    try {
      final response = await dioClient.get('${ApiConstants.products}/categories');
      final List<dynamic> data = response.data;
      return data.map((json) => CategoryModel.fromJson(json as String)).toList();
    } on DioException catch (e) {
      throw ServerException(
        e.response?.data['message'] ?? 'Failed to fetch categories',
        e.response?.statusCode,
      );
    }
  }

  @override
  Future<List<ProductModel>> fetchProductsByCategory(String category) async {
    try {
      final response = await dioClient.get(
        '${ApiConstants.products}/category/$category',
      );
      final List<dynamic> data = response.data;
      return data.map((json) => ProductModel.fromJson(json)).toList();
    } on DioException catch (e) {
      throw ServerException(
        e.response?.data['message'] ?? 'Failed to fetch products by category',
        e.response?.statusCode,
      );
    }
  }
}

@riverpod
ProductRemoteDataSource productRemoteDataSource(Ref ref) {
  return ProductRemoteDataSourceImpl(ref.watch(dioClientProvider));
}
