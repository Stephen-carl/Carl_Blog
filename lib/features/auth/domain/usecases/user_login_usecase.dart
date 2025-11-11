import 'package:carl_blog/core/error/failures.dart';
import 'package:carl_blog/core/usecase/usecase.dart';
import 'package:carl_blog/core/common/entities/user.dart';
import 'package:carl_blog/features/auth/domain/repository/auth_repository.dart';
import 'package:fpdart/fpdart.dart';

// this login usecase implements a usecase which takes in a success type and param

class UserLogin implements UseCase<User, UserLoginParam> {
  // this to call the repo
  final AuthRepository authRepository;
  UserLogin(this.authRepository);

  @override
  Future<Either<Failures, User>> call(UserLoginParam params) async{
    // then return the repo method
    return await authRepository.loginWithEmailPassword(
      email: params.email,
      password: params.password,
    );
  }
}

// the login param
class UserLoginParam {
  final String email;
  final String password;

  UserLoginParam({required this.email, required this.password});
}
