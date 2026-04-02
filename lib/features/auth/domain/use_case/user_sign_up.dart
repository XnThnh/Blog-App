import 'package:blog_app/core/error/failures.dart';
import 'package:blog_app/core/use_case/use_case.dart';
import 'package:blog_app/features/auth/domain/repository/auth_repository.dart';
import 'package:fpdart/src/either.dart';

import '../../../../core/entity/user.dart';

class UserSignUp implements UseCase<User, UserSignUpParam> {
  final AuthRepository authRepository;

  UserSignUp({required this.authRepository});

  @override
  Future<Either<Failures, User>> call(UserSignUpParam param) async {
    return await authRepository.signUpWithEmailAndPassword(
      name: param.name,
      email: param.email,
      password: param.password,
    );
  }
}

class UserSignUpParam {
  final String name;
  final String email;
  final String password;

  UserSignUpParam({
    required this.name,
    required this.email,
    required this.password,
  });
}
