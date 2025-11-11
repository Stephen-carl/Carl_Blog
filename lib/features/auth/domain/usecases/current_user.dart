import 'package:carl_blog/core/error/failures.dart';
import 'package:carl_blog/core/usecase/usecase.dart';
import 'package:carl_blog/core/common/entities/user.dart';
import 'package:carl_blog/features/auth/domain/repository/auth_repository.dart';
import 'package:fpdart/fpdart.dart';


class CurrentUser implements UseCase<User,NoParams> {
  // repo object
  final AuthRepository authRepository;

  CurrentUser(this.authRepository);
  
  @override
  Future<Either<Failures, User>> call(NoParams params) async {
    // call the repo method
    return await authRepository.currentUser();
  }
  
}

// bcus i don't have to pass any parameter to get the current user
class  NoParams {
  
}