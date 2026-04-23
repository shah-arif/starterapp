import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:starterapp/features/my_hostel/domain/entities/category.dart';

part 'category_model.freezed.dart';
part 'category_model.g.dart';

@freezed
abstract class CategoryModel with _$CategoryModel {
  const CategoryModel._();

  const factory CategoryModel({
    required String name,
  }) = _CategoryModel;

  factory CategoryModel.fromJson(String json) => CategoryModel(name: json);

  Category toEntity() {
    return Category(
      name: name,
      displayName: _formatDisplayName(name),
    );
  }

  factory CategoryModel.fromEntity(Category entity) {
    return CategoryModel(name: entity.name);
  }

  static String _formatDisplayName(String category) {
    // Convert "men's clothing" to "Men's Clothing"
    return category
        .split(' ')
        .map((word) => word.isEmpty ? '' : word[0].toUpperCase() + word.substring(1))
        .join(' ');
  }
}