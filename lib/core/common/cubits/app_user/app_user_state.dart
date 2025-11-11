part of 'app_user_cubit.dart';

sealed class AppUserState {}

// when the user is logged out
final class AppUserInitial extends AppUserState {}

// when user is logged in
final class AppUserLoggedIn extends AppUserState {
  // it should take a user object
  final User user;
  AppUserLoggedIn(this.user);
}
