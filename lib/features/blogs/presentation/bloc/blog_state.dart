import 'package:flutter/cupertino.dart';

import '../../domain/entity/blog.dart';

@immutable
sealed class BlogState {}

final class BlogInitial extends BlogState {}


final class BlogLoading extends BlogState {}

final class BlogFailure extends BlogState {
  final String error;
  BlogFailure(this.error);
}

final class BlogSuccess extends BlogState {}

final class BlogGetAllSuccess extends BlogState{
  final List<Blog> blogs;
  BlogGetAllSuccess(this.blogs);
}
