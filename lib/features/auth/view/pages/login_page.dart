import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quintus_tech_assignment/core/common/widgets/loader.dart';
import 'package:quintus_tech_assignment/core/utils/push_page.dart';
import 'package:quintus_tech_assignment/core/utils/show_snackbar.dart';
import 'package:quintus_tech_assignment/features/auth/bloc/auth_bloc.dart';
import 'package:quintus_tech_assignment/features/auth/view/pages/signup_page.dart';
import 'package:quintus_tech_assignment/features/auth/view/widgets/auth_field.dart';
import 'package:quintus_tech_assignment/features/auth/view/widgets/auth_gradient_button.dart';
import 'package:quintus_tech_assignment/features/blog/view/blog_page.dart';

class LogInPage extends StatefulWidget {
  const LogInPage({super.key});

  @override
  State<LogInPage> createState() => _LogInPageState();
}

class _LogInPageState extends State<LogInPage> {
  final _formkey = GlobalKey<FormState>();

  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    //
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(18.0),
        child: BlocConsumer<AuthBloc, AuthState>(
          listener: (context, state) {
            if (state is AuthFailure) {
              print('AuthFailure in Login Page: ${state.message}');
              showSnackBar(context, state.message);
            } else if (state is AuthSuccess) {
              pushCupertino(context, BlogPageScreen());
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
                    'Sign In',
                    style: TextStyle(fontSize: 44, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 50),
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
                    text: "Sign In",
                    onPressed: () {
                      if (_formkey.currentState?.validate() ?? false) {
                        // Trigger the login event in the AuthBloc
                        // context.read<AuthBloc>().add(
                        //   AuthLogInEvent(
                        //     email: _emailController.text,
                        //     password: _passwordController.text,
                        //   ),
                        // );
                      }
                    },
                  ),
                  const SizedBox(height: 50),
                  GestureDetector(
                    onTap: () {
                      Navigator.of(context).push(
                        CupertinoPageRoute(
                          builder: (context) => const SignupPage(),
                        ),
                      );
                    },
                    child: RichText(
                      text: TextSpan(
                        text: 'Don\'t have an account ?   ',
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(color: Colors.white, fontSize: 16),
                        children: [
                          TextSpan(
                            text: 'Sign Up',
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
