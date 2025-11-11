import 'package:carl_blog/core/common/cubits/app_user/app_user_cubit.dart';
import 'package:carl_blog/core/common/entities/user.dart';
import 'package:carl_blog/features/auth/domain/usecases/current_user.dart';
import 'package:carl_blog/features/auth/domain/usecases/user_login_usecase.dart';
import 'package:carl_blog/features/auth/domain/usecases/user_sign_up_usecase.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  // here i have to call the usecases
  final UserSignUp _userSignUp;
  final UserLogin _userLogin;
  final CurrentUser _currentUser;
  // call the cubit
  final AppUserCubit _appUserCubit;
  // create a constructor to initalize the usecase
  AuthBloc(
    {
    // get the usecase instances from the parameter
    required UserSignUp userSignUp,
    required UserLogin userLogin,
    required CurrentUser currentUser,
    required AppUserCubit appUserCubit,
  })
    // initialize the usecase
    // the private variable takes the value of the parameter and does not change or maek it accessible
    : _userSignUp = userSignUp,
       _userLogin = userLogin,
       _currentUser = currentUser,
        _appUserCubit = appUserCubit,
       super(AuthInitial()) {

    // catch all loading states
    on<AuthEvent>((_,emit) => emit(AuthLoading()));

    // for the signup
    on<AuthSignUpEvent>((event, emit) async {
      // call the usecase call function
      // which takes in a distinct set of params
      // we are either going to display a failure or a success which bloc is going to choose how to handle
      final res = await _userSignUp(
        UserSignUpParams(
          name: event.name,
          email: event.email,
          password: event.password,
        ),
      );

      // use fold to handle the result
      res.fold(
        (l) {
          // return the message for failure
          // remember failure is an object from failures class with a message property
          emit(AuthFailure(l.message));
        },
        (user) {
          // update the app user cubit
          _appUserCubit.updateUser(user);
          // on success emit success state
          emit(AuthSuccess(user));
        },
      );
    });

    // for the login
    on<AuthSignInEvent>((event, emit) async {
      // call the usecase call function
      final res = await _userLogin(
        // use the param class to pass in the params
        UserLoginParam(email: event.email, password: event.password),
      );

      // handle the result
      res.fold((l) => emit(AuthFailure(l.message)), (user) {
        // update the app user cubit
        _appUserCubit.updateUser(user);
        // on success emit success state
        emit(AuthSuccess(user));
      });
    });

    // get current user event handling
    on<AuthGetCurrentUserEvent>((event, emit) async {
      // call the usecase call function
      final res = await _currentUser(NoParams());

      // handle the result
      res.fold((l) => emit(AuthFailure(l.message)), (user) {
        // update the app user cubit
        _appUserCubit.updateUser(user);
        // on success emit success state
        emit(AuthSuccess(user));
      });
    });
  }
}
