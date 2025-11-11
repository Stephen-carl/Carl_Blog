import 'package:carl_blog/core/common/cubits/app_user/app_user_cubit.dart';
import 'package:carl_blog/core/theme/theme.dart';
import 'package:carl_blog/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:carl_blog/features/auth/presentation/pages/signup_screen.dart';
import 'package:carl_blog/features/blog/presentation/bloc/blog_bloc.dart';
import 'package:carl_blog/features/blog/presentation/pages/blog_home.dart';
import 'package:carl_blog/init_dependency.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() async {
  // to ensure all aspects are initialized
  WidgetsFlutterBinding.ensureInitialized();
  // then connect to the db
  await initDependency();
  runApp(
    MultiBlocProvider(
      providers: [
        // also provide the app user cubit
        BlocProvider(create: (_) => serviceLocator<AppUserCubit>()),
        BlocProvider(
          // i have to provide the service locator with the type of bloc i want
          create: (_) => serviceLocator<AuthBloc>(),
        ),
        
        BlocProvider(create: (_) => serviceLocator<BlogBloc>()),
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    super.initState();
    // get the current user when the app starts
    context.read<AuthBloc>().add(AuthGetCurrentUserEvent());
  }

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Carl\'s Blog',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dartThemeMode,
      home: BlocSelector<AppUserCubit, AppUserState, bool>(
        selector: (state) {
          // it should return true if user is logged in and there is a user object
          return state is AppUserLoggedIn;
        },
        builder: (context, state) {
          if (state) {
            // if user is logged in, show home screen
            return BlogHome();
          }
          return SignupScreen();
        },
      ),
    );
  }
}
