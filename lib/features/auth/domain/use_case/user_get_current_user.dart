import 'package:blog_app/core/error/failures.dart';
import 'package:blog_app/core/use_case/use_case.dart';
import 'package:blog_app/features/auth/domain/repository/auth_repository.dart';
import 'package:fpdart/src/either.dart';

import '../../../../core/entity/user.dart';

class UserGetCurrentUser implements UseCase<User,NoParam>{
  AuthRepository authRepository;
  UserGetCurrentUser({required this.authRepository});

  @override
  Future<Either<Failures, User>> call(NoParam param) async{
    return await authRepository.getCurrentUser();
  }

}