import 'dart:io';

import 'package:blog_app/core/error/failures.dart';
import 'package:blog_app/core/use_case/use_case.dart';
import 'package:blog_app/features/blogs/domain/repository/blog_repository.dart';
import 'package:fpdart/src/either.dart';

import '../entity/blog.dart';

class BlogUploadUseCase implements UseCase<Blog, BlogUploadParam> {
  BlogRepository blogRepository;

  BlogUploadUseCase({required this.blogRepository});

  @override
  Future<Either<Failures, Blog>> call(param) {
    return blogRepository.uploadBlog(
      image: param.image,
      title: param.title,
      content: param.content,
      posterId: param.posterId,
      topics: param.topics,
    );
  }
}

class BlogUploadParam {
  final File image;
  final String title;
  final String content;
  final String posterId;
  final List<String> topics;

  BlogUploadParam({
    required this.image,
    required this.title,
    required this.content,
    required this.posterId,
    required this.topics,
});
}
