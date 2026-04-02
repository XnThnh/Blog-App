import 'package:blog_app/core/cubits/app_user/app_user_cubit.dart';
import 'package:blog_app/core/entity/user.dart';
import 'package:blog_app/core/use_case/use_case.dart';
import 'package:blog_app/features/auth/domain/use_case/user_get_current_user.dart';
import 'package:blog_app/features/auth/domain/use_case/user_sign_in.dart';
import 'package:blog_app/features/auth/domain/use_case/user_sign_up.dart';
import 'package:blog_app/features/auth/presentation/bloc/auth/auth_event.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final UserSignUp _userSignUp;
  final UserSignIn _userSignIn;
  final UserGetCurrentUser _userGetCurrentUser;
  final AppUserCubit _appUserCubit;

  AuthBloc(
    this._userSignUp,
    this._userSignIn,
    this._userGetCurrentUser,
    this._appUserCubit,
  ) : super(AuthInitial()) {
    on<AuthEvent>((event, emit) => emit(AuthLoading()));

    on<AuthSignUp>((event, emit) async {
      final res = await _userSignUp(
        UserSignUpParam(
          name: event.name,
          email: event.email,
          password: event.password,
        ),
      );

      res.fold(
        (l) => emit(AuthFailure(message: l.error)),
        (user) => _setCurrentUser(user, emit),
      );
    });

    on<AuthSignIn>((event, emit) async {
      final res = await _userSignIn(
        UserSignInParam(email: event.email, password: event.password),
      );

      res.fold(
        (l) => emit(AuthFailure(message: l.error)),
        (user) => _setCurrentUser(user, emit),
      );
    });

    on<AuthGetCurrentUser>((event, emit) async {
      final res = await _userGetCurrentUser.call(NoParam());

      res.fold(
        (l) => emit(AuthFailure(message: l.error)),
        (r) => _setCurrentUser(r, emit),
      );
    });
  }

  void _setCurrentUser(User user, Emitter<AuthState> emitter) {
    _appUserCubit.setUser(user);
    emitter(AuthSuccess(user: user));
  }
}
