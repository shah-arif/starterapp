import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:starterapp/features/my_hostel/domain/entities/rating.dart';

part 'rating_model.freezed.dart';
part 'rating_model.g.dart';

/// Data layer model with JSON serialization
@freezed
abstract class RatingModel with _$RatingModel {
  const RatingModel._(); // Required for custom methods

  const factory RatingModel({
    required double rate,
    required int count,
  }) = _RatingModel;

  factory RatingModel.fromJson(Map<String, dynamic> json) =>
      _$RatingModelFromJson(json);

  /// Convert model to entity (data layer -> domain layer)
  Rating toEntity() {
    return Rating(
      rate: rate,
      count: count,
    );
  }

  /// Convert entity to model (domain layer -> data layer)
  factory RatingModel.fromEntity(Rating entity) {
    return RatingModel(
      rate: entity.rate,
      count: entity.count,
    );
  }
}