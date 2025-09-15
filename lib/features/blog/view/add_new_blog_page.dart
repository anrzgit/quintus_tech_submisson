import 'dart:io';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quintus_tech_assignment/core/common/widgets/loader.dart';
import 'package:quintus_tech_assignment/core/theme/app_pallete.dart';
import 'package:quintus_tech_assignment/core/utils/pick_image.dart';
import 'package:quintus_tech_assignment/core/utils/push_page.dart';
import 'package:quintus_tech_assignment/core/utils/show_snackbar.dart';
import 'package:quintus_tech_assignment/features/auth/bloc/auth_bloc.dart';
import 'package:quintus_tech_assignment/features/blog/bloc/blog_bloc.dart';
import 'package:quintus_tech_assignment/features/blog/view/blog_page_screen.dart';
import 'package:quintus_tech_assignment/features/blog/view/widgets/blog_editer.dart';

class AddNewBlogPage extends StatefulWidget {
  const AddNewBlogPage({super.key});

  @override
  State<AddNewBlogPage> createState() => _AddNewBlogPageState();
}

class _AddNewBlogPageState extends State<AddNewBlogPage> {
  final listOfTags = ['Tech', 'Business', 'Programming', 'Entertainment'];
  final titleController = TextEditingController();
  final contentController = TextEditingController();

  final formkey = GlobalKey<FormState>();

  List<String> selectedTopics = [];

  void uploadBlog() {
    if (formkey.currentState!.validate() && selectedTopics.isNotEmpty) {
      final authState = context.read<AuthBloc>().state;

      if (authState is AuthSuccess) {
        final posterId = authState.user.id;
        final posterName = authState.user.name;

        print('user ${authState.user}');
        context.read<BlogBloc>().add(
          BlogUploadEvent(
            title: titleController.text,
            content: contentController.text,
            posterId: posterId,
            topics: selectedTopics,
            posterName: posterName ?? 'Unknown',
          ),
        );
      }
    } else {
      showSnackBar(context, "Fill all the required fields");
    }
  }

  @override
  void dispose() {
    titleController.dispose();
    contentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add New Blog'),
        actions: [IconButton(onPressed: uploadBlog, icon: Icon(Icons.check))],
      ),
      body: BlocConsumer<BlogBloc, BlogState>(
        listener: (context, state) {
          if (state is BlogFailure) {
            showSnackBar(context, state.error);
          } else if (state is BlogUploadSuccess) {
            pushCupertino(context, BlogPageScreen());
          }
        },
        builder: (context, state) {
          if (state is BlogLoading) {
            return Loader();
          }
          return SingleChildScrollView(
            child: Padding(
              padding: EdgeInsetsGeometry.all(18),
              child: Form(
                key: formkey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    const SizedBox(height: 20),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: listOfTags
                            .map(
                              (e) => Padding(
                                padding: EdgeInsets.symmetric(horizontal: 8),
                                child: GestureDetector(
                                  onTap: () {
                                    if (selectedTopics.contains(e)) {
                                      selectedTopics.remove(e);
                                    } else {
                                      selectedTopics.add(e);
                                    }
                                    setState(() {});
                                  },

                                  child: Chip(
                                    backgroundColor: selectedTopics.contains(e)
                                        ? AppPallete.gradient1
                                        : AppPallete.backgroundColor,
                                    label: Text(e),
                                    side: BorderSide(
                                      color: AppPallete.borderColor,
                                    ),
                                  ),
                                ),
                              ),
                            )
                            .toList(),
                      ),
                    ),
                    SizedBox(height: 20),
                    BlogEditer(
                      hintText: 'Blog Title',
                      textEditingController: titleController,
                      maxLines: 1,
                    ),
                    SizedBox(height: 20),
                    BlogEditer(
                      hintText: 'Blog Content',
                      textEditingController: contentController,
                      maxLines: null,
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
