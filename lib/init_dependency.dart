import 'package:carl_blog/core/common/cubits/app_user/app_user_cubit.dart';
import 'package:carl_blog/core/network/internet_checker.dart';
import 'package:carl_blog/core/secrets/app_secrets.dart';
import 'package:carl_blog/features/auth/data/datasource/auth_remote_ds.dart';
import 'package:carl_blog/features/auth/data/repository/auth_repo_iml.dart';
import 'package:carl_blog/features/auth/domain/repository/auth_repository.dart';
import 'package:carl_blog/features/auth/domain/usecases/current_user.dart';
import 'package:carl_blog/features/auth/domain/usecases/user_login_usecase.dart';
import 'package:carl_blog/features/auth/domain/usecases/user_sign_up_usecase.dart';
import 'package:carl_blog/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:carl_blog/features/blog/data/datasource/blog_remote_ds.dart';
import 'package:carl_blog/features/blog/data/repository/blog_repo_impl.dart';
import 'package:carl_blog/features/blog/domain/repository/blog_repo.dart';
import 'package:carl_blog/features/blog/domain/usecases/get_all_blogs.dart';
import 'package:carl_blog/features/blog/domain/usecases/upload_blog.dart';
import 'package:carl_blog/features/blog/presentation/bloc/blog_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

// instanciate get_it
final serviceLocator = GetIt.instance;

Future<void> initDependency() async {
  _initAuth();
  _initBlog();

  // instead of bombarding the main.dart file with all the dependencies
  // final supabase =
  final supabase = await Supabase.initialize(
    url: AppSecrets.supabaseUrl,
    anonKey: AppSecrets.supabaseAnonKey,
  );
  // this should be called first and once only
  // bcus i only want one instance of supabase all through the app
  serviceLocator.registerLazySingleton(() => supabase.client);

  // register the internet checker
  serviceLocator.registerFactory(()=>InternetConnection());

  // core
  // i need to register the app user cubit here and maintain it as a lazy singleton state
  serviceLocator.registerLazySingleton(() => AppUserCubit());
  serviceLocator.registerFactory<ConnectionChecker>(() => ConnectionCheckerImpl(serviceLocator()));
}

// separate functions for the different dependencies
void _initAuth() {
  // here, i can register the dependecies for auth only
  // why i used factory is bcus i want a new instance of the datascource
  serviceLocator.registerFactory<AuthRemoteDS>(
    // i had to specify the type of the datasource
    () => AuthRemoteDSImpl(
      // i don't have to mention the supabase client bcus as long as it is registered, the servicelocator
      // will look at the type of parameter required and provide it from its registry
      serviceLocator(),
    ),
  );

  serviceLocator.registerFactory<AuthRepository>(
    () => AuthRepoIml(serviceLocator(), serviceLocator()),
  );

  // for the usecases
  serviceLocator.registerFactory<UserSignUp>(
    () => UserSignUp(serviceLocator()),
  );

  serviceLocator.registerFactory<UserLogin>(() => UserLogin(serviceLocator()));

  serviceLocator.registerFactory<CurrentUser>(
    () => CurrentUser(serviceLocator()),
  );

  // bloc has to be lazy singleton bcus i want only one instance of it all through the app
  serviceLocator.registerLazySingleton(
    () => AuthBloc(
      userSignUp: serviceLocator(),
      userLogin: serviceLocator(),
      currentUser: serviceLocator(),
      appUserCubit: serviceLocator(),
    ),
  );
}

void _initBlog() {
  serviceLocator
    ..registerFactory<BlogRemoteDataSource>(
      () => BlogRemoteDataSourceImpl(serviceLocator()),
    )
    ..registerFactory<BlogRepository>(() => BlogRepoImpl(serviceLocator()))
    ..registerFactory<UploadBlog>(() => UploadBlog(serviceLocator()))
    ..registerFactory<GetAllBlogs>(() => GetAllBlogs(serviceLocator()))
    ..registerLazySingleton(
      () =>
          BlogBloc(uploadBlog: serviceLocator(), getAllBlogs: serviceLocator()),
    );
}
