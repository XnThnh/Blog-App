import 'package:blog_app/core/cubits/app_user/app_user_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../entity/user.dart';

class AppUserCubit extends Cubit<AppUserState> {
  AppUserCubit() : super(AppUserStateInitial());

  void setUser(User? user) {
    if (user == null) {
      emit(AppUserStateInitial());
    } else {
      emit(AppUserLoggedIn(user));
    }
  }
}
