import 'package:blog_app/core/use_case/use_case.dart';
import 'package:blog_app/features/blogs/domain/use_case/blog_get_all.dart';
import 'package:blog_app/features/blogs/domain/use_case/blog_upload.dart';
import 'package:blog_app/features/blogs/presentation/bloc/blog_event.dart';
import 'package:blog_app/features/blogs/presentation/bloc/blog_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BlogBloc extends Bloc<BlogEvent, BlogState> {
  BlogUploadUseCase _blogUploadUseCase;
  BlogGetAllUseCase _blogGetAllUseCase;

  BlogBloc({
    required BlogUploadUseCase blogUploadUseCase,
    required BlogGetAllUseCase blogGetAllUseCase,
  }) : _blogGetAllUseCase = blogGetAllUseCase,
       _blogUploadUseCase = blogUploadUseCase,
       super(BlogInitial()) {
    on<BlogEvent>((event, emit) => emit(BlogLoading()));
    on<BlogUpload>((event, emit) async {
      final response = await _blogUploadUseCase.call(
        BlogUploadParam(
          image: event.image,
          title: event.title,
          content: event.content,
          posterId: event.posterId,
          topics: event.topics,
        ),
      );

      response.fold(
        (l) => emit(BlogFailure(l.error)),
        (r) => emit(BlogSuccess()),
      );
    });

    on<BlogGetAll>((event, emit) async {
      final res = await _blogGetAllUseCase.call(NoParam());

      res.fold((l) => emit(BlogFailure(l.error)), (r) => emit(BlogGetAllSuccess(r)),);
    });
  }
}
