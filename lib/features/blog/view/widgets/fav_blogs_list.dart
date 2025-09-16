import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quintus_tech_assignment/core/common/widgets/loader.dart';
import 'package:quintus_tech_assignment/features/auth/bloc/auth_bloc.dart';
import 'package:quintus_tech_assignment/features/blog/bloc/blog_bloc.dart';
import 'package:quintus_tech_assignment/features/blog/view/widgets/blog_card.dart';

class FavBlogsList extends StatefulWidget {
  const FavBlogsList({super.key});

  @override
  State<FavBlogsList> createState() => _FavBlogsListState();
}

class _FavBlogsListState extends State<FavBlogsList> {
  @override
  void initState() {
    final authState = context.read<AuthBloc>().state;
    if (authState is AuthSuccess) {
      context.read<BlogBloc>().add(
        FetchFavoriteBlogsEvent(blogIds: authState.user.favoriteBlogs ?? []),
      );
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 300,
      width: double.infinity,
      child: BlocBuilder<BlogBloc, BlogState>(
        builder: (context, state) {
          if (state is BlogLoading) {
            return const Loader();
          }
          if (state is BlogFailure) {
            return Center(child: Text(state.error));
          }
          if (state is FavoriteBlogsDisplaySuccess) {
            if (state.blogs.isEmpty) {
              return const Center(
                child: Text('You have no favorite blogs yet.'),
              );
            }
            return ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: state.blogs.length,
              itemBuilder: (context, index) {
                final blog = state.blogs[index];
                return BlogCard(blog: blog, color: Colors.blueGrey);
              },
            );
          }
          // Default initial state
          return const SizedBox();
        },
      ),
    );
  }
}
