// an interface that defines method for calls to th database
import 'package:carl_blog/core/error/exceptions.dart';
import 'package:carl_blog/features/auth/data/models/user_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

abstract interface class AuthRemoteDS {
  Future<UserModel> signUpWithEmailPassword({
    required String name,
    required String email,
    required String password,
  });

  Future<UserModel> loginWithEmailPassword({
    required String email,
    required String password,
  });

  // to get the current user from a session
  Future<UserModel?> getCurrentUser();

  // to get the current user session
  Session? get currentUserSession;
}

// class to implement the interface
class AuthRemoteDSImpl implements AuthRemoteDS {
  // this will create a client to interact with supabase
  SupabaseClient supabaseClient;
  AuthRemoteDSImpl(this.supabaseClient);

  @override
  Session? get currentUserSession => supabaseClient.auth.currentSession;

  @override
  Future<UserModel> loginWithEmailPassword({
    required String email,
    required String password,
  }) async {
    try {
      // here make call to API
      final response = await supabaseClient.auth.signInWithPassword(
        password: password,
        email: email,
      );

      if (response.user == null) {
        throw ServerException('User is null');
      }
      // return the user model,
      // so only id, email and name will be returned
      return UserModel.fromJson(response.user!.toJson());
    } on AuthException catch (e) {
      throw ServerException(e.message);
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<UserModel> signUpWithEmailPassword({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      // here make call to API
      final response = await supabaseClient.auth.signUp(
        password: password,
        email: email,
        // if i have other data that should be in the table for user
        data: {'name': name},
      );

      if (response.user == null) {
        throw ServerException('User is null');
      }
      // return the user model,
      // so only id, email and name will be returned
      return UserModel.fromJson(response.user!.toJson());
    } on AuthException catch (e) {   // this error put here is better to mitigate the error the user sees
      throw ServerException(e.message);
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<UserModel?> getCurrentUser() async {
    try {
      // to be sure the user session is not null
      if (currentUserSession != null) {
        // trying to speak to the database directly
        final res = await supabaseClient
            .from('profiles')
            .select()
            .eq('id', currentUserSession!.user.id);
        // bcus the result is a list, i have to pick the first item then convert to usermodel
        // i also have to copy with to add the email field bcus it is not in the profiles table
        return UserModel.fromJson(
          res.first,
        ).copyWith(email: currentUserSession!.user.email);
      }
      return null;
    } on AuthException catch (e) {
      throw ServerException(e.message);
    } catch (e) {
      throw ServerException(e.toString());
    }
  }
}
