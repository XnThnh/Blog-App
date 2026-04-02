import 'package:blog_app/core/cubits/app_user/app_user_state.dart';
import 'package:blog_app/core/theme/app_pallete.dart';
import 'package:blog_app/core/utils/pick_image.dart';
import 'package:blog_app/core/widgets/loader.dart';
import 'package:blog_app/core/widgets/snackbar.dart';
import 'package:blog_app/features/blogs/presentation/bloc/blog_bloc.dart';
import 'package:blog_app/features/blogs/presentation/bloc/blog_event.dart';
import 'package:blog_app/features/blogs/presentation/bloc/blog_state.dart';
import 'package:blog_app/features/blogs/presentation/pages/blog_page.dart';
import 'package:blog_app/features/blogs/presentation/widgets/blog_editor.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/cubits/app_user/app_user_cubit.dart';

class AddPage extends StatefulWidget {
  static final route = MaterialPageRoute(builder: (context) => AddPage());

  const AddPage({super.key});

  @override
  State<AddPage> createState() => _AddPageState();
}

class _AddPageState extends State<AddPage> {
  final titleController = TextEditingController();
  final contentController = TextEditingController();
  final selectedList = <String>[];
  final formKey = GlobalKey<FormState>();
  var image;

  void checkAndUploadBlog() {
    if (formKey.currentState!.validate() &&
        selectedList.isNotEmpty &&
        image != null) {
      String userId =
          (context.read<AppUserCubit>().state as AppUserLoggedIn).user.id;

      context.read<BlogBloc>().add(
        BlogUpload(
          image: image,
          title: titleController.text,
          content: contentController.text,
          posterId: userId,
          topics: selectedList,
        ),
      );
    }
  }

  @override
  void dispose() {
    titleController.dispose();
    contentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Add New Page"),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              checkAndUploadBlog();
            },
            icon: Icon(CupertinoIcons.add_circled),
          ),
        ],
      ),
      body: BlocConsumer<BlogBloc, BlogState>(
        builder: (context, state) {
          if (state is BlogLoading) {
            return Loader();
          }

          return SingleChildScrollView(
            child: Form(
              key: formKey,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    image != null
                        ? SizedBox(
                            height: 150,
                            width: double.infinity,
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(16),
                              child: Image(
                                image: FileImage(image),
                                fit: BoxFit.fill,
                              ),
                            ),
                          )
                        : GestureDetector(
                            onTap: () {
                              setState(() async {
                                image = await pickImage();
                              });
                            },
                            child: DottedBorder(
                              options: RoundedRectDottedBorderOptions(
                                color: AppPallete.borderColor,
                                dashPattern: const [10, 4],
                                radius: Radius.circular(16),
                              ),
                              child: Container(
                                height: 150,
                                width: double.infinity,
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(Icons.folder_open, size: 40),
                                    SizedBox(height: 10),
                                    Text(
                                      "Select your image",
                                      style: TextStyle(fontSize: 15),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                    const SizedBox(height: 10),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children:
                            [
                                  'Business',
                                  'Technology',
                                  'Programming',
                                  'Entertainment',
                                ]
                                .map(
                                  (e) => GestureDetector(
                                    onTap: () {
                                      if (selectedList.contains(e)) {
                                        selectedList.remove(e);
                                      } else {
                                        selectedList.add(e);
                                      }

                                      setState(() {});
                                    },
                                    child: Container(
                                      margin: EdgeInsets.only(right: 10),
                                      child: Chip(
                                        label: Text(e),
                                        side: selectedList.contains(e)
                                            ? null
                                            : BorderSide(
                                                color: AppPallete.borderColor,
                                              ),
                                        color: selectedList.contains(e)
                                            ? WidgetStatePropertyAll(
                                                AppPallete.gradient1,
                                              )
                                            : null,
                                      ),
                                    ),
                                  ),
                                )
                                .toList(),
                      ),
                    ),
                    SizedBox(height: 10),
                    BlogEditor(
                      controller: titleController,
                      hintText: "Blog Title",
                    ),
                    SizedBox(height: 10),
                    BlogEditor(
                      controller: contentController,
                      hintText: "Blog Content",
                    ),
                  ],
                ),
              ),
            ),
          );
        },
        listener: (context, state) {
          if (state is BlogSuccess) {
            Navigator.pushAndRemoveUntil(
              context,
              BlogPage.route(),
              (route) => false,
            );
          } else if (state is BlogFailure) {
            showSnackBar(context, state.error.toString());
            print(state.error.toString());
          }
        },
      ),
    );
  }
}
