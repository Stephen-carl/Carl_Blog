import 'dart:io';

import 'package:carl_blog/core/error/exceptions.dart';
import 'package:carl_blog/core/error/failures.dart';
import 'package:carl_blog/features/blog/data/datasource/blog_remote_ds.dart';
import 'package:carl_blog/features/blog/data/model/blog_model.dart';
import 'package:carl_blog/features/blog/domain/entities/blog.dart';
import 'package:carl_blog/features/blog/domain/repository/blog_repo.dart';
import 'package:fpdart/fpdart.dart';
import 'package:uuid/uuid.dart';

class BlogRepoImpl implements BlogRepository {
  // get the datasource
  final BlogRemoteDataSource blogRemoteDataSource;

  BlogRepoImpl(this.blogRemoteDataSource);
  
  @override
  Future<Either<Failures, Blog>> uploadBlog({required File image, required String title, required String content, required String posterId, required List<String> topics}) async{
    try {
      // create blog model from the passed data
      // generate a unique id for the blog with uuid package
      BlogModel blogModel = BlogModel(id: Uuid().v1(), posterId: posterId, title: title, content: content, imageUrl: '', topics: topics, updatedAt: DateTime.now());
      // then call the supabase storage
      final theImage = await blogRemoteDataSource.uploadImage(image: image, blog: blogModel);

      // i have to edit the image url
      blogModel = blogModel.copyWith(imageUrl: theImage);

      // call the upload
      final blog = await blogRemoteDataSource.uploadBlog(blogModel);
      return right(blog);
    } on ServerException catch (e) {
      return left(Failures(e.message));
    }
  }
  
  @override
  Future<Either<Failures, List<Blog>>> getAllBlogs() async{
    try {
      final blogs = await blogRemoteDataSource.getAllBlogs();
      return right(blogs);
    } on ServerException catch (e) {
      return left(Failures(e.toString()));  
    }
  }
  
}