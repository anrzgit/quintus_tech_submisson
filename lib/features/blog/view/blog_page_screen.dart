import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quintus_tech_assignment/core/common/widgets/loader.dart';
import 'package:quintus_tech_assignment/core/theme/app_pallete.dart';
import 'package:quintus_tech_assignment/core/utils/push_page.dart';
import 'package:quintus_tech_assignment/core/utils/show_snackbar.dart';
import 'package:quintus_tech_assignment/features/auth/bloc/auth_bloc.dart';
import 'package:quintus_tech_assignment/features/blog/bloc/blog_bloc.dart';
import 'package:quintus_tech_assignment/features/blog/view/add_new_blog_page.dart';
import 'package:quintus_tech_assignment/features/blog/view/widgets/blog_card.dart';
import 'package:quintus_tech_assignment/features/blog/view/widgets/blog_drawer.dart';

class BlogPageScreen extends StatefulWidget {
  const BlogPageScreen({super.key});

  @override
  State<BlogPageScreen> createState() => _BlogPageScreenState();
}

class _BlogPageScreenState extends State<BlogPageScreen> {
  @override
  void initState() {
    context.read<BlogBloc>().add(FetchAllBlogsEvent());
    super.initState();
  }

  Color gradientColor(int index) {
    switch (index) {
      case 1:
        return AppPallete.gradient1;

      case 2:
        return AppPallete.gradient2;

      default:
        return AppPallete.gradient3;
    }
  }

  @override
  Widget build(BuildContext context) {
    final authState = context.read<AuthBloc>().state;
    final user = authState is AuthSuccess ? authState.user : null;
    return Scaffold(
      appBar: AppBar(title: const Text('Blog Page'), actions: []),
      drawer: BlogDrawer(),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          pushCupertino(context, AddNewBlogPage());
        },
        child: const Icon(Icons.add),
      ),
      body: BlocConsumer<BlogBloc, BlogState>(
        listener: (context, state) {
          if (state is BlogFailure) {
            showSnackBar(context, 'unable to fetch blogs');
          }
        },
        builder: (context, state) {
          if (state is BlogLoading) {
            return const Loader();
          }
          if (state is BlogDisplaySuccess) {
            if (state.blogs.isEmpty) {
              return Center(
                child: Text(
                  'hello ${user?.name ?? 'User is null'}, click + to add some notes ',
                  style: TextStyle(color: Colors.red[400]),
                ),
              );
            }
            return ListView.builder(
              itemCount: state.blogs.length,
              itemBuilder: (context, index) {
                final blog = state.blogs[index];
                return BlogCard(blog: blog, color: gradientColor(index));
              },
            );
          }

          return Center(
            child: Text(
              'hello ${user?.name ?? 'User is null'}, click + to add some notes ',
              style: TextStyle(color: Colors.red[400]),
            ),
          );
        },
      ),
    );
  }
}
