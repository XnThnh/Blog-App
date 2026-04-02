import 'package:blog_app/core/widgets/loader.dart';
import 'package:blog_app/core/widgets/snackbar.dart';
import 'package:blog_app/features/blogs/presentation/bloc/blog_bloc.dart';
import 'package:blog_app/features/blogs/presentation/bloc/blog_event.dart';
import 'package:blog_app/features/blogs/presentation/pages/add_page.dart';
import 'package:blog_app/features/blogs/presentation/pages/blog_viewer.dart';
import 'package:blog_app/features/blogs/presentation/widgets/blog_card.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/app_pallete.dart';
import '../bloc/blog_state.dart';

class BlogPage extends StatefulWidget {
  static route() => MaterialPageRoute(builder: (context) => BlogPage());

  const BlogPage({super.key});

  @override
  State<BlogPage> createState() => _BlogPageState();
}

class _BlogPageState extends State<BlogPage> {
  @override
  void initState() {
    super.initState();
    context.read<BlogBloc>().add(BlogGetAll());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Blog App"),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(context, AddPage.route);
            },
            icon: Icon(CupertinoIcons.add_circled),
          ),
        ],
      ),
      body: BlocConsumer<BlogBloc, BlogState>(
        builder: (context, state) {
          if (state is BlogLoading) {
            return const Loader();
          }

          if (state is BlogGetAllSuccess) {
            print(state.blogs);
            return ListView.builder(
              itemCount: state.blogs.length,
              itemBuilder: (context, index) => GestureDetector(
                onTap: () => Navigator.push(context, BlogViewer.route(state.blogs[index])),
                child: BlogCard(
                  blog: state.blogs[index],
                  color: index % 3 == 0
                      ? AppPallete.gradient1
                      : index % 3 == 1
                      ? AppPallete.gradient2
                      : AppPallete.gradient3,
                ),
              ),
            );
          }
          return Container();
        },
        listener: (context, state) {
          if (state is BlogFailure) {
            showSnackBar(context, state.error);
          }
        },
      ),
    );
  }
}
