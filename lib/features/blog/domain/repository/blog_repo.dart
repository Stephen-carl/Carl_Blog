import 'dart:io';

import 'package:carl_blog/core/error/failures.dart';
import 'package:carl_blog/features/blog/domain/entities/blog.dart';
import 'package:fpdart/fpdart.dart';


abstract interface class BlogRepository {
  // i will accept this from the usecase/bloc and pass this to the repo impl to merge with the blog model
  Future<Either<Failures, Blog>> uploadBlog({
    required File image,
    required String title,
    required String content,
    required String posterId,
    required List<String> topics,
  });

  // list of blogs
  Future<Either<Failures, List<Blog>>> getAllBlogs();
}