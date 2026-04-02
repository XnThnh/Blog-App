import 'package:blog_app/core/error/failures.dart';
import 'package:blog_app/features/auth/data/models/user_model.dart';
import 'package:fpdart/fpdart.dart';

import '../../../../core/entity/user.dart';

abstract interface class AuthRepository {
  Future<Either<Failures, User>> signUpWithEmailAndPassword({
    required String name,
    required String email,
    required String password,
  });

  Future<Either<Failures, User>> signInWithEmailAndPassword({
    required String email,
    required String password,
  });

  Future<Either<Failures,User>> getCurrentUser();
}
