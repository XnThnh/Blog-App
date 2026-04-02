import 'package:blog_app/core/error/failures.dart';
import 'package:blog_app/core/use_case/use_case.dart';
import 'package:fpdart/src/either.dart';

import '../../../../core/entity/user.dart';
import '../repository/auth_repository.dart';

class UserSignIn implements UseCase<User, UserSignInParam> {
  final AuthRepository authRepository;

  UserSignIn({required this.authRepository});

  @override
  Future<Either<Failures, User>> call(UserSignInParam param) async {
    return await authRepository.signInWithEmailAndPassword(
      email: param.email,
      password: param.password,
    );
  }
}

class UserSignInParam {
  final String email;
  final String password;

  UserSignInParam({required this.email, required this.password});
}
