import 'dart:io';

import 'package:blog_app/core/error/exception.dart';
import 'package:blog_app/features/blogs/data/model/blog_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

abstract interface class BlogRemoteDataSource {
  Future<BlogModel> uploadBlog(BlogModel blog);

  Future<String> uploadImage(File image,BlogModel blog);

  Future<List<BlogModel>> getAllBlog();
}

class BlogRemoteDataSourceImpl extends BlogRemoteDataSource {
  final SupabaseClient supabaseClient;
  
  BlogRemoteDataSourceImpl({required this.supabaseClient});
  
  @override
  Future<BlogModel> uploadBlog(BlogModel blog) async {
    try{
      final response = await supabaseClient.from('blogs').insert(blog.toJson()).select();
      return BlogModel.fromJson(response[0]);
    } catch(e){
      throw ServerException(message: e.toString());
    }
  }

  @override
  Future<String> uploadImage(File image, BlogModel blog) async{
    try{
      await supabaseClient.storage.from('blog_images').upload(blog.id, image);
      return supabaseClient.storage.from('blog_images').getPublicUrl(blog.id);
    }catch(e){
      throw ServerException(message: e.toString());
    }
  }

  @override
  Future<List<BlogModel>> getAllBlog() async{
    try{
      final response = await supabaseClient.from('blogs').select('*,profiles (name)');
      return response.map((blog) => BlogModel.fromJson(blog).copyWith(userName: blog['profiles']["name"]),).toList();
    }catch(e){
      throw ServerException(message: e.toString());
    }
  }

}
