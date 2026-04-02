import 'package:flutter/material.dart';

class BlogEditor extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  const BlogEditor({super.key, required this.controller, required this.hintText});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      decoration: InputDecoration(hintText: hintText),
      controller: controller,
      maxLines: null,
      validator: (value) {
        if(value!.isEmpty){
          return "Please enter $hintText";
        }else{
          return null;
        }
      },
    );
  }
}
