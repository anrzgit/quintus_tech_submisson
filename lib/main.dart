import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quintus_tech_assignment/core/common/constants.dart';
import 'package:quintus_tech_assignment/core/common/widgets/loader.dart';
import 'package:quintus_tech_assignment/core/theme/cubit/theme_cubit.dart';
import 'package:quintus_tech_assignment/core/theme/theme.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:quintus_tech_assignment/core/utils/push_page.dart';
import 'package:quintus_tech_assignment/core/utils/show_snackbar.dart';
import 'package:quintus_tech_assignment/features/auth/bloc/auth_bloc.dart';
import 'package:quintus_tech_assignment/features/auth/repo/auth_repo.dart';
import 'package:quintus_tech_assignment/features/auth/view/pages/login_page.dart';
import 'package:quintus_tech_assignment/features/blog/bloc/blog_bloc.dart';
import 'package:quintus_tech_assignment/features/blog/repo/blog_repo.dart';
import 'package:quintus_tech_assignment/features/blog/search/bloc/search_bloc.dart';
import 'package:quintus_tech_assignment/features/blog/view/blog_page_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await Hive.openBox(Constants.usersBox);
  await Hive.openBox(Constants.sessionBox);
  await Hive.openBox(Constants.blogBox);
  await Hive.openBox(Constants.settingsBox);
  runApp(
    MultiRepositoryProvider(
      providers: [
        RepositoryProvider(create: (context) => AuthRepository()),
        RepositoryProvider(create: (context) => BlogRepo()),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) =>
                AuthBloc(authRepository: context.read<AuthRepository>())
                  ..add(AuthStatusChecked()),
          ),
          BlocProvider(
            create: (context) => BlogBloc(blogRepo: context.read<BlogRepo>()),
          ),
          BlocProvider(create: (context) => ThemeCubit()),
        ],
        child: const MyApp(),
      ),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeCubit, ThemeData>(
      builder: (context, themeState) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Quintus Tech Assignment',
          theme: themeState,
          home: BlocConsumer<AuthBloc, AuthState>(
            listener: (context, state) {
              if (state is AuthFailure) {
                showSnackBar(context, state.error);
              }
            },
            builder: (context, state) {
              if (state is AuthSuccess) {
                final user = state.user;
                print('Logged in user: $user');
                return BlogPageScreen();
              }
              if (state is AuthUnauthenticated || state is AuthFailure) {
                return const LogInPage();
              }
              // This covers AuthInitial and AuthLoading states.
              return const Scaffold(body: Center(child: Loader()));
            },
          ),
        );
      },
    );
  }
}
