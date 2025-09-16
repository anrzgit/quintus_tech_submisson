import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quintus_tech_assignment/core/theme/app_pallete.dart';
import 'package:quintus_tech_assignment/core/theme/cubit/theme_cubit.dart';
import 'package:quintus_tech_assignment/core/theme/theme.dart';
import 'package:quintus_tech_assignment/core/utils/push_page.dart';
import 'package:quintus_tech_assignment/features/auth/bloc/auth_bloc.dart';
import 'package:quintus_tech_assignment/features/auth/view/pages/login_page.dart';
import 'package:quintus_tech_assignment/features/blog/bloc/blog_bloc.dart';

class BlogDrawer extends StatefulWidget {
  const BlogDrawer({super.key});

  @override
  State<BlogDrawer> createState() => _BlogDrawerState();
}

class _BlogDrawerState extends State<BlogDrawer> {
  @override
  Widget build(BuildContext context) {
    final authState = context.read<AuthBloc>().state;
    final user = authState is AuthSuccess ? authState.user : null;
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(color: AppPallete.gradient1),
            child: Text(
              'Hello ${user?.name ?? 'User Not Found'}',
              style: TextStyle(color: Colors.white, fontSize: 24),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.home),
            title: const Text('Home'),
            onTap: () {
              Navigator.pop(context);
            },
          ),
          ListTile(
            leading: const Icon(Icons.logout),
            title: const Text('Logout'),
            onTap: () {
              context.read<AuthBloc>().add(AuthSignOutEvent());
              pushAndRemoveUntilCupertino(context, const LogInPage());
            },
          ),
          ListTile(
            leading: const Icon(Icons.delete),
            title: const Text('Delete All Blogs'),
            onTap: () {
              context.read<BlogBloc>().add(DeleteAllBlogsEvent());
            },
          ),
          const Divider(),
          ListTile(
            leading: Icon(
              context.watch<ThemeCubit>().state == AppTheme.darkThemeMode
                  ? Icons.light_mode
                  : Icons.dark_mode,
            ),
            title: const Text('Toggle Theme'),
            onTap: () {
              context.read<ThemeCubit>().toggleTheme();
            },
          ),
        ],
      ),
    );
  }
}
