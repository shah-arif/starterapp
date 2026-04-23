import 'package:freezed_annotation/freezed_annotation.dart';

part 'rating.freezed.dart';

/// Domain entity - Pure business object with no JSON serialization
@freezed
abstract class Rating with _$Rating {
  const factory Rating({
    required double rate,
    required int count,
  }) = _Rating;
}