import 'package:freezed_annotation/freezed_annotation.dart';
import 'rating.dart';

part 'product.freezed.dart';

/// Domain entity - Pure business object with no JSON serialization
@freezed
abstract class Product with _$Product {
  const factory Product({
    required int id,
    required String title,
    required String description,
    required double price,
    required String image,
    required Rating rating,
  }) = _Product;
}