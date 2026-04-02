import 'package:blog_app/core/cubits/app_user/app_user_cubit.dart';
import 'package:blog_app/features/auth/data/data_sources/auth_remote_data_source.dart';
import 'package:blog_app/features/auth/data/repository/auth_repository_impl.dart';
import 'package:blog_app/features/auth/domain/repository/auth_repository.dart';
import 'package:blog_app/features/auth/domain/use_case/user_get_current_user.dart';
import 'package:blog_app/features/auth/domain/use_case/user_sign_in.dart';
import 'package:blog_app/features/auth/domain/use_case/user_sign_up.dart';
import 'package:blog_app/features/auth/presentation/bloc/auth/auth_bloc.dart';
import 'package:blog_app/features/blogs/data/data_source/blog_local_data_source.dart';
import 'package:blog_app/features/blogs/data/data_source/blog_remote_data_source.dart';
import 'package:blog_app/features/blogs/domain/use_case/blog_get_all.dart';
import 'package:blog_app/features/blogs/domain/use_case/blog_upload.dart';
import 'package:blog_app/features/blogs/presentation/bloc/blog_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:hive/hive.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';
import 'package:path_provider/path_provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'core/internet/internet_checker.dart';
import 'core/secrets/app_sercret.dart';
import 'features/blogs/data/repository/blog_repository_impl.dart';
import 'features/blogs/domain/repository/blog_repository.dart';

final serviceLocator = GetIt.instance;

Future<void> initAuthDependencies() async {
  final supabase = await Supabase.initialize(
    url: AppSercrets.BACKEND_URl,
    anonKey: AppSercrets.KEY,
  );
  serviceLocator.registerLazySingleton(() => supabase.client);

  serviceLocator.registerLazySingleton(() => AppUserCubit());

  final directory = await getApplicationDocumentsDirectory();
  Hive.defaultDirectory = directory.path;
  serviceLocator.registerLazySingleton(() => Hive.box(name: "blogs"),);

  _initAuth();
  _initBlog();
}

void _initAuth() {
  serviceLocator.registerFactory<InternetChecker>(
    () => InternetCheckImpl(InternetConnection()),
  );

  serviceLocator.registerFactory<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(supabaseClient: serviceLocator()),
  );

  serviceLocator.registerFactory<AuthRepository>(
    () => AuthRepositoryImpl(
      authRemoteDataSource: serviceLocator(),
      internetChecker: serviceLocator(),
    ),
  );

  serviceLocator.registerFactory(
    () => UserSignUp(authRepository: serviceLocator()),
  );

  serviceLocator.registerFactory(
    () => UserSignIn(authRepository: serviceLocator()),
  );

  serviceLocator.registerFactory(
    () => UserGetCurrentUser(authRepository: serviceLocator()),
  );

  serviceLocator.registerLazySingleton(
    () => AuthBloc(
      serviceLocator(),
      serviceLocator(),
      serviceLocator(),
      serviceLocator(),
    ),
  );
}

void _initBlog() {

  serviceLocator
    ..registerFactory<BlogRemoteDataSource>(
      () => BlogRemoteDataSourceImpl(supabaseClient: serviceLocator()),
    )
    ..registerFactory<BlogLocalDataSource>(() => BlogLocalDataSourceImpl(box: serviceLocator()),)
    ..registerFactory<BlogRepository>(
      () => BlogRepositoryImpl(blogRemoteDataSource: serviceLocator(), blogLocalDataSource: serviceLocator(), internetChecker: serviceLocator()),
    )
    ..registerFactory(() => BlogUploadUseCase(blogRepository: serviceLocator()))
    ..registerFactory(() => BlogGetAllUseCase(blogRepository: serviceLocator()))
    ..registerLazySingleton(
      () => BlogBloc(
        blogGetAllUseCase: serviceLocator(),
        blogUploadUseCase: serviceLocator(),
      ),
    );
}
