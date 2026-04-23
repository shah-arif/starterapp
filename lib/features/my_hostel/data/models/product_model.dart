import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:starterapp/features/my_hostel/data/models/rating_model.dart';
import 'package:starterapp/features/my_hostel/domain/entities/product.dart';

part 'product_model.freezed.dart';
part 'product_model.g.dart';

/// Data layer model with JSON serialization
@freezed
abstract class ProductModel with _$ProductModel {
  const ProductModel._(); // Required for custom methods

  const factory ProductModel({
    required int id,
    required String title,
    required String description,
    required double price,
    required String image,
    required RatingModel rating,
  }) = _ProductModel;

  factory ProductModel.fromJson(Map<String, dynamic> json) =>
      _$ProductModelFromJson(json);

  /// Convert model to entity (data layer -> domain layer)
  Product toEntity() {
    return Product(
      id: id,
      title: title,
      description: description,
      price: price,
      image: image,
      rating: rating.toEntity(),
    );
  }

  /// Convert entity to model (domain layer -> data layer)
  factory ProductModel.fromEntity(Product entity) {
    return ProductModel(
      id: entity.id,
      title: entity.title,
      description: entity.description,
      price: entity.price,
      image: entity.image,
      rating: RatingModel.fromEntity(entity.rating),
    );
  }
}