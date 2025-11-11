// here i have to store the blogs locally and get them too
import 'package:carl_blog/features/blog/data/model/blog_model.dart';
import 'package:hive/hive.dart';

abstract interface class BlogLocalDS{
  void uploadLocalBlogs({required List<BlogModel> blogs});
  List<BlogModel> getLocalBlogs();
}

class BlogLocalDSImpl implements BlogLocalDS{
  final Box box;
  BlogLocalDSImpl(this.box);

  @override
  List<BlogModel> getLocalBlogs() {
    // create emty list
    List<BlogModel> blogs = [];
    // read from the database using a for loop incase of mulitple
    for (int i = 0; i < box.length; i++) {
      blogs.add(BlogModel.fromJson(box.get(i.toString())));
    }

    return blogs;
    
  }

  @override
  void uploadLocalBlogs({required List<BlogModel> blogs}) {
    // I first need to clear the storage to avoif repeated blogs
    box.clear();
    // write to the database using a for loop incase of mulitple
    // box.write(() {
      
    // }
    // );
    for (int i = 0; i < blogs.length; i++) {
      box.put(i.toString(), blogs[i].toJson());
    
    }
  }

}