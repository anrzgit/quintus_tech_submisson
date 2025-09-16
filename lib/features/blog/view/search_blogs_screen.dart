import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quintus_tech_assignment/core/common/widgets/loader.dart';
import 'package:quintus_tech_assignment/core/theme/app_pallete.dart';
import 'package:quintus_tech_assignment/core/utils/show_snackbar.dart';
import 'package:quintus_tech_assignment/features/blog/search/bloc/search_bloc.dart';
import 'package:quintus_tech_assignment/features/blog/view/widgets/blog_card.dart';

class SearchBlogsScreen extends StatefulWidget {
  const SearchBlogsScreen({super.key});

  @override
  State<SearchBlogsScreen> createState() => _SearchBlogsScreenState();
}

class _SearchBlogsScreenState extends State<SearchBlogsScreen> {
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _searchFocusNode = FocusNode();

  @override
  void initState() {
    context.read<SearchBloc>().add(SearchBlogsEvent(query: ''));
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _searchFocusNode.requestFocus();
    });
    super.initState();
  }

  @override
  void dispose() {
    _searchController.dispose();
    _searchFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Search Blogs'),
        // You can add other actions if needed
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              controller: _searchController,
              focusNode: _searchFocusNode,
              decoration: InputDecoration(
                hintText: 'Search blogs by title...',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onChanged: (query) {
                context.read<SearchBloc>().add(SearchBlogsEvent(query: query));
              },
            ),
          ),
          Expanded(
            child: BlocConsumer<SearchBloc, SearchState>(
              listener: (context, state) {
                if (state is SearchFailure) {
                  showSnackBar(context, 'Unable to fetch blogs');
                }
              },
              builder: (context, state) {
                if (state is SearchLoading) {
                  return const Loader();
                }
                if (state is SearchDisplaySuccess) {
                  if (state.blogs.isEmpty) {
                    return Center(
                      child: Text(
                        _searchController.text.isNotEmpty
                            ? 'No blogs found for "${_searchController.text}"'
                            : 'Click + to add some notes',
                        style: TextStyle(color: Colors.red[400]),
                      ),
                    );
                  }
                  return ListView.builder(
                    itemCount: state.blogs.length,
                    itemBuilder: (context, index) {
                      final blog = state.blogs[index];
                      return BlogCard(
                        blog: blog,
                        color: AppPallete().gradientColor(index),
                      );
                    },
                  );
                }
                // Default initial state
                return const Center(
                  child: Text('Start by searching for a blog.'),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
