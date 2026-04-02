import 'package:blog_app/features/blogs/data/model/blog_model.dart';
import 'package:hive/hive.dart';

abstract class BlogLocalDataSource {
  List<BlogModel> loadBlog();

  void addAllBlog({required List<BlogModel> blogs});
}

class BlogLocalDataSourceImpl implements BlogLocalDataSource {
  final Box box;

  BlogLocalDataSourceImpl({required this.box});

  @override
  void addAllBlog({required List<BlogModel> blogs}) {
    box.clear();
    box.write(() {
      for (int i = 0; i < blogs.length; i++) {
        box.put((i.toString()), blogs[i].toJson());
      }
    });
  }

  @override
  List<BlogModel> loadBlog() {
    List<BlogModel> blogs = [];

    box.read(() {
      for (int i = 0; i < box.length; i++) {
        blogs.add(BlogModel.fromJson(box.get(i.toString())));
      }
    },);

    return blogs;
  }
}
