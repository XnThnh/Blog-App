import 'package:blog_app/core/formular/calculate_reading_time.dart';
import 'package:blog_app/core/theme/app_pallete.dart';
import 'package:flutter/material.dart';

import '../../domain/entity/blog.dart';

class BlogCard extends StatelessWidget {
  final Blog blog;
  final Color color;

  const BlogCard({super.key, required this.blog, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200,
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SingleChildScrollView(
                child: Row(
                  children: blog.topic
                      .map(
                        (e) => Container(
                      margin: EdgeInsets.only(right: 10),
                      child: Chip(label: Text(e)),
                    ),
                  )
                      .toList(),
                ),
              ),
              Text(
                blog.title,
                style: TextStyle(color: AppPallete.whiteColor, fontSize: 20,fontWeight: FontWeight.bold),
              ),
            ],
          ),
          Text("${calculateReadingTime(blog.content)} min")
        ],
      ),
    );
  }
}
