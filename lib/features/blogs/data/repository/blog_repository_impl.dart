import 'dart:io';

import 'package:blog_app/core/error/exception.dart';
import 'package:blog_app/core/error/failures.dart';
import 'package:blog_app/core/internet/internet_checker.dart';
import 'package:blog_app/features/blogs/data/data_source/blog_local_data_source.dart';
import 'package:blog_app/features/blogs/data/data_source/blog_remote_data_source.dart';
import 'package:blog_app/features/blogs/data/model/blog_model.dart';
import 'package:blog_app/features/blogs/domain/entity/blog.dart';
import 'package:blog_app/features/blogs/domain/repository/blog_repository.dart';
import 'package:fpdart/src/either.dart';
import 'package:uuid/uuid.dart';

class BlogRepositoryImpl implements BlogRepository {
  final BlogRemoteDataSource blogRemoteDataSource;
  final InternetChecker internetChecker;
  final BlogLocalDataSource blogLocalDataSource;

  BlogRepositoryImpl({required this.blogLocalDataSource, required this.internetChecker, required this.blogRemoteDataSource});

  @override
  Future<Either<Failures, BlogModel>> uploadBlog({
    required File image,
    required String title,
    required String content,
    required String posterId,
    required List<String> topics,
  }) async {
    try {
      BlogModel blogModel = BlogModel(
        Uuid().v1(),
        posterId,
        title,
        content,
        "",
        topics,
        DateTime.now(),
        null
      );

      final imageUrl = await blogRemoteDataSource.uploadImage(image, blogModel);
      blogModel = blogModel.copyWith(image_url: imageUrl);
      return right(await blogRemoteDataSource.uploadBlog(blogModel));
    } on ServerException catch (e) {
      return left(Failures(e.message));
    }
  }

  @override
  Future<Either<Failures, List<Blog>>> getAllBlog() async{
    try{
      if(!await internetChecker.isConnected){
        final response = await blogLocalDataSource.loadBlog();
        return right(response);
      }

      final response = await blogRemoteDataSource.getAllBlog();
      blogLocalDataSource.addAllBlog(blogs: response);
      return right(response);
    }on ServerException catch(e){
      return left(Failures(e.message));
    }
  }
}
