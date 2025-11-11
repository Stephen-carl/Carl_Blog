import 'package:carl_blog/core/error/failures.dart';
import 'package:carl_blog/core/usecase/usecase.dart';
import 'package:carl_blog/features/auth/domain/usecases/current_user.dart';
import 'package:carl_blog/features/blog/domain/entities/blog.dart';
import 'package:carl_blog/features/blog/domain/repository/blog_repo.dart';
import 'package:fpdart/fpdart.dart';

class GetAllBlogs implements UseCase<List<Blog>, NoParams> {
  // i need to access the repository
  final BlogRepository blogRepository;
  GetAllBlogs(this.blogRepository);
  @override
  Future<Either<Failures, List<Blog>>> call(NoParams params) async{
    return await blogRepository.getAllBlogs();
  }

}