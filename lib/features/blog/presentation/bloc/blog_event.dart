part of 'blog_bloc.dart';

@immutable
sealed class BlogEvent {}

// upload the blog
class BlogUploadEvent extends BlogEvent{
  final String posterId;
  final String title;
  final String content;
  final File image;
  final List<String> topics;

  BlogUploadEvent({
    required this.posterId,
    required this.title,
    required this.content,
    required this.image,
    required this.topics,
  });
}
// get all blogs
class BlogGetAllBlogsEvent extends BlogEvent{}
