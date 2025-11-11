import 'package:carl_blog/core/error/failures.dart';
import 'package:fpdart/fpdart.dart';


// this should contain the interface for usescases
abstract interface class UseCase<SuccessType, Params> {
  Future<Either<Failures, SuccessType>> call(Params params);
}