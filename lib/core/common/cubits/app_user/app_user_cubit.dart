import 'package:carl_blog/core/common/entities/user.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'app_user_state.dart';

class AppUserCubit extends Cubit<AppUserState> {
  AppUserCubit() : super(AppUserInitial());

  // function to set user as logged in
  // user could be null
  void updateUser(User? user){
    // if user is null could come from logout
    if (user == null) {
      emit(AppUserInitial());
    } else{
      emit(AppUserLoggedIn(user));
    }
  }
}
