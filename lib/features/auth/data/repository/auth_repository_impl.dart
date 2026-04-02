import 'package:blog_app/core/error/exception.dart';
import 'package:blog_app/core/error/failures.dart';
import 'package:blog_app/features/auth/data/data_sources/auth_remote_data_source.dart';
import 'package:blog_app/features/auth/domain/repository/auth_repository.dart';
import 'package:fpdart/src/either.dart';

import '../../../../core/entity/user.dart';
import '../../../../core/internet/internet_checker.dart';
import '../models/user_model.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource authRemoteDataSource;
  final InternetChecker internetChecker;


  AuthRepositoryImpl({required this.internetChecker, required this.authRemoteDataSource});

  @override
  Future<Either<Failures, User>> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      if(!await internetChecker.isConnected){
        return left(Failures("No internet connection"));
      }

      final user = await authRemoteDataSource.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      return right(user);
    } on ServerException catch (e) {
      return left(Failures(e.toString()));
    }
  }

  @override
  Future<Either<Failures, User>> signUpWithEmailAndPassword({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      if(!await internetChecker.isConnected){
        return left(Failures("No internet connection"));
      }

      final user = await authRemoteDataSource.signUpWithEmailAndPassword(
        name: name,
        email: email,
        password: password,
      );

      return right(user);
    } on ServerException catch (e) {
      return left(Failures(e.toString()));
    }
  }

  @override
  Future<Either<Failures, User>> getCurrentUser() async {
    try {
      if(!await internetChecker.isConnected){
        final session = authRemoteDataSource.session;
        if(session == null){
          return left(Failures("No internet connection"));
        }else {
          return right(UserModel(id: session.user.id,email: session.user.email!,name: ""));
        }
      }

      final res = await authRemoteDataSource.getCurrentUser();

      if (res == null) {
        return left(Failures("User is null"));
      } else {
        return right(res);
      }
    } on ServerException catch (e) {
      return left(Failures(e.toString()));
    }
  }
}
