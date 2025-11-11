import 'package:carl_blog/core/common/widgets/loader.dart';
import 'package:carl_blog/core/theme/app_pallete.dart';
import 'package:carl_blog/core/utils/show_snackbar.dart';
import 'package:carl_blog/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:carl_blog/features/auth/presentation/pages/login_screen.dart';
import 'package:carl_blog/features/auth/presentation/routes/navigate.dart'
    as navigate;
import 'package:carl_blog/features/auth/presentation/widgets/auth_gradient_button.dart';
import 'package:carl_blog/features/auth/presentation/widgets/auth_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  // define the text editing controller
  late final TextEditingController _nameController;
  late final TextEditingController _emailController;
  late final TextEditingController _passwordController;

  // form key
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    // initialoze the controllers
    _nameController = TextEditingController();
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    // super.dispose should be called last
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(20),
        child: BlocConsumer<AuthBloc, AuthState>(
          listener: (context, state) {
            if (state is AuthFailure) {
              showSnackBar(context, state.message);
            } else if (state is AuthSuccess) {
              showSnackBar(
                context,
                'Account created successfully. Please login.',
              );
              // navigate to login screen
              Navigator.pushReplacement(
                context,
                navigate.routing(LoginScreen()),
              );
            }
          },
          builder: (context, state) {
            // if the state is loading, show a loading indicator
            if (state is AuthLoading) {
              return Loader();
            } else {
              return Form(
                // the form takes a Globalkey
                key: _formKey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Sign Up',
                      style: TextStyle(
                        // size and weight
                        fontSize: 50,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 30),

                    // the input fields are the same, so i have to create a widget for it.
                    AuthTextField(
                      controller: _nameController,
                      hintText: 'Name',
                    ),

                    SizedBox(height: 15),

                    AuthTextField(
                      controller: _emailController,
                      hintText: 'Email',
                      keyboardType: TextInputType.emailAddress,
                    ),

                    SizedBox(height: 15),

                    AuthTextField(
                      controller: _passwordController,
                      hintText: 'Password',
                      isPassword: true,
                    ),

                    SizedBox(height: 30),

                    // this component helps me build a gradient button,
                    // i can also know how to build a gradient backgroud of anything from here
                    AuthGradientButton(
                      onPressed: () {
                        // check if the form is valid
                        if (_formKey.currentState!.validate()) {
                          // if the form is valid, i can perform the signup operation
                          // call the bloc event to handle signup
                          context.read<AuthBloc>().add(
                            AuthSignUpEvent(
                              email: _emailController.text.trim(),
                              password: _passwordController.text.trim(),
                              name: _nameController.text.trim(),
                            ),
                          );
                        }
                      },
                      label: 'Sign Up',
                    ),

                    SizedBox(height: 20),

                    GestureDetector(
                      onTap: () => Navigator.push(
                        context,
                        navigate.routing(LoginScreen()),
                      ),
                      child: RichText(
                        text: TextSpan(
                          text: 'Already have an account? ',
                          style: Theme.of(context).textTheme.titleMedium,
                          // pass in list of other tect on the same line
                          children: [
                            TextSpan(
                              text: 'Sign In',
                              style: Theme.of(context).textTheme.titleMedium
                                  ?.copyWith(
                                    color: AppPallete.gradient2,
                                    fontWeight: FontWeight.bold,
                                  ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }
          },
        ),
      ),
    );
  }
}
