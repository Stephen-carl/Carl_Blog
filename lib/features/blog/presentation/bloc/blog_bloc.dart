import 'dart:io';

import 'package:carl_blog/features/auth/domain/usecases/current_user.dart';
import 'package:carl_blog/features/blog/domain/entities/blog.dart';
import 'package:carl_blog/features/blog/domain/usecases/get_all_blogs.dart';
import 'package:carl_blog/features/blog/domain/usecases/upload_blog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'blog_event.dart';
part 'blog_state.dart';

class BlogBloc extends Bloc<BlogEvent, BlogState> {
  // use case
  final UploadBlog _uploadBlog;
  final GetAllBlogs _getAllBlogs;

  BlogBloc({
    required UploadBlog uploadBlog,
    required GetAllBlogs getAllBlogs,
  }) : _uploadBlog = uploadBlog, _getAllBlogs = getAllBlogs,super(BlogInitial()) {
    // on any event first load
    on<BlogEvent>((event, emit) => emit(BlogInitial()));

    on<BlogUploadEvent>(_uploadBlogFn);
    on<BlogGetAllBlogsEvent>(_getAllBlogsFn);
  }

  // create a function for the blog upload, just to separate the logic and cleaner code
  void _uploadBlogFn(BlogUploadEvent event, Emitter<BlogState> emit) async {
    final res = await _uploadBlog(
      UploadBlogParams(
        posterId: event.posterId,
        title: event.title,
        content: event.content,
        image: event.image,
        topics: event.topics,
      ),
    );

    res.fold((l) => emit(BlogError(l.message)), (r) => emit(BlogSuccess()));
  }

  void _getAllBlogsFn(BlogGetAllBlogsEvent event, Emitter<BlogState> emit) async {
    final res = await _getAllBlogs(NoParams());

    res.fold((l) => emit(BlogError(l.message)), (r) => emit(BlogGetBlogs(r)));
  }

}
