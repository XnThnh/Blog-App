import 'package:blog_app/core/formular/calculate_reading_time.dart';
import 'package:blog_app/core/utils/format_date.dart';
import 'package:flutter/material.dart';

import '../../domain/entity/blog.dart';

class BlogViewer extends StatelessWidget {
  static route(Blog blog) =>
      MaterialPageRoute(builder: (context) => BlogViewer(blog: blog));

  final Blog blog;

  const BlogViewer({super.key, required this.blog});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Text(
                blog.title,
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10),
              Text("By ${blog.userName}"),
              SizedBox(height: 10,),
              Text("${formatDatedMMMYYYY(blog.updated_at)} . ${calculateReadingTime(blog.content)} min"),
              SizedBox(height: 10,),
              ClipRRect(
                borderRadius: BorderRadius.all(Radius.circular(10)),
                child: Image.network(blog.image_url),
              ),
              SizedBox(height: 10,),
              Text(blog.content, style: TextStyle(fontSize: 16,height: 2)),
            ],
          ),
        ),
      ),
    );
  }
}
