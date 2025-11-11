// import the usecase
import 'package:carl_blog/core/error/failures.dart';
import 'package:carl_blog/core/usecase/usecase.dart';
import 'package:carl_blog/core/common/entities/user.dart';
import 'package:carl_blog/features/auth/domain/repository/auth_repository.dart';
import 'package:fpdart/fpdart.dart';

// return a success type and take the params
class UserSignUp implements UseCase<User, UserSignUpParams> {
  // the repository
  final AuthRepository authRepository;
  // the constructor
  UserSignUp(this.authRepository);
  
  @override
  Future<Either<Failures, User>> call(UserSignUpParams params) async {
    // call the auth repository
    return await authRepository.signUpWithEmailPassword(
      name: params.name,
      email: params.email,
      password: params.password,
    );
  }

}

// create class to hold the parameters
class UserSignUpParams{
  final String name;
  final String email;
  final String password;
  UserSignUpParams({
    required this.name,
    required this.email,
    required this.password,
  });
}