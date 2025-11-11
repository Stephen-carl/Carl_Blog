// this repo implements the the repo in the domain
import 'package:carl_blog/core/error/exceptions.dart';
import 'package:carl_blog/core/error/failures.dart';
import 'package:carl_blog/core/network/internet_checker.dart';
import 'package:carl_blog/features/auth/data/datasource/auth_remote_ds.dart';
import 'package:carl_blog/core/common/entities/user.dart';
import 'package:carl_blog/features/auth/domain/repository/auth_repository.dart';
import 'package:fpdart/fpdart.dart';


// this repo tries to match the methods in the interface and help coordinate the response from the backend call coming from the data source.
class AuthRepoIml implements AuthRepository {
  // call the datasource
  // to get access to its defined methods
  AuthRemoteDS authRemoteDS;

   // all network related stuff should be in the repo
  final ConnectionChecker _connectionChecker;

  // put in constructor
  AuthRepoIml(this.authRemoteDS, this._connectionChecker);


  @override
  Future<Either<Failures, User>> loginWithEmailPassword({
    required String email,
    required String password,
  }) async{
    try {
      // if the there is no connection
      if (!await _connectionChecker.isConnected) {
        return left(Failures("No internet connection"));
      }
      // this just get the result of the communication to the backend server
      final user = await authRemoteDS.loginWithEmailPassword(
        email: email,
        password: password,
      );

      // so i am passin the whole model here
      return right(user);
    } on ServerException catch (e) {
      return left(Failures(e.message));
    }
  }

  @override
  Future<Either<Failures, User>> signUpWithEmailPassword({
    required String name,
    required String email,
    required String password,
  }) async{
    try {
      // if the there is no connection
      if (!await _connectionChecker.isConnected) {
        return left(Failures("No internet connection"));
      }
      // this just get the result of the communication to the backend server
      final user = await authRemoteDS.signUpWithEmailPassword(
        name: name,
        email: email,
        password: password,
      );

      // so i am passin gthe whole model here
      return right(user);
    } on ServerException catch (e) {
      // we have to handle the exception that is being thrown from the call in the datasource
      return left(Failures(e.message));
    }
  }
  
  @override
  Future<Either<Failures, User>> currentUser() async {
    try {
      // if the there is no connection
      if (!await _connectionChecker.isConnected) {
        return left(Failures("No internet connection"));
      }
      // get the user
      final user = await authRemoteDS.getCurrentUser();
      // check if a user is returned
      if (user != null) {
        return left(Failures("No user logged in"));
      }
      return right(user!);
    } on ServerException catch(e) {
      return left(Failures(e.message));
    }
  }
}
