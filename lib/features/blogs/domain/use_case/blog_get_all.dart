import 'package:blog_app/core/error/failures.dart';
import 'package:blog_app/core/use_case/use_case.dart';
import 'package:blog_app/features/blogs/domain/entity/blog.dart';
import 'package:blog_app/features/blogs/domain/repository/blog_repository.dart';
import 'package:fpdart/src/either.dart';

class BlogGetAllUseCase implements UseCase<List<Blog>,NoParam>{
  BlogRepository blogRepository;
  BlogGetAllUseCase({required this.blogRepository});
  @override
  Future<Either<Failures, List<Blog>>> call(NoParam param) {
    return blogRepository.getAllBlog();
  }
}