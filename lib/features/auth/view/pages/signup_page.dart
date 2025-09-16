import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quintus_tech_assignment/core/common/widgets/loader.dart';
import 'package:quintus_tech_assignment/core/utils/push_page.dart';
import 'package:quintus_tech_assignment/core/utils/show_snackbar.dart';
import 'package:quintus_tech_assignment/features/auth/bloc/auth_bloc.dart';
import 'package:quintus_tech_assignment/features/auth/view/pages/login_page.dart';
import 'package:quintus_tech_assignment/features/auth/view/widgets/auth_field.dart';
import 'package:quintus_tech_assignment/features/auth/view/widgets/auth_gradient_button.dart';
import 'package:quintus_tech_assignment/features/blog/view/blog_page_screen.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final _formkey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  void _signUpUser() {
    if (_passwordController.text.length < 6) {
      showSnackBar(context, 'Password must be at least 6 characters long');
      return;
    }
    if (_formkey.currentState!.validate()) {
      BlocProvider.of<AuthBloc>(context).add(
        AuthSignUpEvent(
          name: _nameController.text,
          email: _emailController.text,
          password: _passwordController.text,
        ),
      );
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(18.0),
        child: BlocConsumer<AuthBloc, AuthState>(
          listener: (context, state) {
            if (state is AuthFailure) {
              showSnackBar(context, state.error);
            } else if (state is AuthSuccess) {
              pushAndRemoveUntilCupertino(context, BlogPageScreen());
            }
          },
          builder: (context, state) {
            if (state is AuthLoading) {
              return const Center(child: Loader());
            }
            return Form(
              key: _formkey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Text(
                    'Sign Up',
                    style: TextStyle(fontSize: 44, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 50),
                  AuthField(hintText: "Name", textController: _nameController),
                  const SizedBox(height: 20),
                  AuthField(
                    hintText: "Email",
                    textController: _emailController,
                  ),
                  const SizedBox(height: 20),
                  AuthField(
                    hintText: "Password",
                    textController: _passwordController,
                    isPassword: true,
                  ),
                  const SizedBox(height: 50),
                  AuthGradientButton(
                    text: "Sign Up",
                    onPressed: () {
                      _signUpUser();
                    },
                  ),
                  const SizedBox(height: 50),
                  GestureDetector(
                    onTap: () {
                      Navigator.of(context).push(
                        CupertinoPageRoute(
                          builder: (context) => const LogInPage(),
                        ),
                      );
                    },
                    child: RichText(
                      text: TextSpan(
                        text: 'Already have an account ?   ',
                        style: Theme.of(
                          context,
                        ).textTheme.titleMedium?.copyWith(fontSize: 16),
                        children: [
                          TextSpan(
                            text: 'Login',
                            style: const TextStyle(
                              color: Color.fromRGBO(187, 63, 221, 1),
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
          },
        ),
      ),
    );
  }
}
