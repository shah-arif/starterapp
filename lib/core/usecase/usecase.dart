import 'package:fpdart/fpdart.dart';
import 'package:starterapp/core/errors/failures.dart';

/// Base UseCase class for Clean Architecture
/// [Input] = type of parameters (can be void)
/// [Output] = type returned by usecase (Entity/Model)
///
/// Always returns Either<Failure, Output>
abstract class UseCase<Output, Input> {
  Future<Either<Failure, Output>> call(Input params);
}

/// Example for no-params usecase
class NoParams {}
