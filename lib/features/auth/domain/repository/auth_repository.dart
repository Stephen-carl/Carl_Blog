// create the interface that has to be implemented in the data repo layer
import 'package:carl_blog/core/error/failures.dart';
import 'package:carl_blog/core/common/entities/user.dart';
import 'package:fpdart/fpdart.dart';

// so basically, i can create my functions that will be implemented and followed strictly later
abstract interface class AuthRepository {
  // Either returns a value of two possible types, either a failure- which then returns a string or
  // statusCode or a Success which returns a Model (how data we are receiving is structured)
  Future<Either<Failures,User>> signUpWithEmailPassword({
    required String name,
    required String email,
    required String password,
  });

  Future<Either<Failures,User>> loginWithEmailPassword({
    required String email,
    required String password,
  });

  // get the current user 
  Future<Either<Failures, User>> currentUser();
}