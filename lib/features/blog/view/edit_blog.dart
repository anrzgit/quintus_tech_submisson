import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quintus_tech_assignment/core/entities/blog.dart';
import 'package:quintus_tech_assignment/core/theme/app_pallete.dart';
import 'package:quintus_tech_assignment/core/utils/show_snackbar.dart';
import 'package:quintus_tech_assignment/features/auth/bloc/auth_bloc.dart';
import 'package:quintus_tech_assignment/features/blog/bloc/blog_bloc.dart';
import 'package:quintus_tech_assignment/features/blog/view/widgets/blog_editer.dart';

class EditBlogScreen extends StatefulWidget {
  final Blog blog;
  const EditBlogScreen({super.key, required this.blog});

  @override
  State<EditBlogScreen> createState() => _EditBlogScreenState();
}

class _EditBlogScreenState extends State<EditBlogScreen> {
  final listOfTags = ['Tech', 'Business', 'Programming', 'Entertainment'];
  final titleController = TextEditingController();
  final contentController = TextEditingController();

  final formkey = GlobalKey<FormState>();

  List<String> selectedTopics = [];

  void uploadEditedBlog() {
    print('Selected topics: $selectedTopics');
    if (formkey.currentState!.validate() && selectedTopics.isNotEmpty) {
      context.read<BlogBloc>().add(
        EditBlogEvent(
          id: widget.blog.id, // Pass the original blog's ID
          title: titleController.text.trim(),
          content: contentController.text.trim(),
          topics: selectedTopics,
        ),
      );
    } else {
      showSnackBar(
        context,
        "Please fill all fields and select at least one topic.",
      );
    }
  }

  @override
  void initState() {
    super.initState();
    titleController.text = widget.blog.title;
    contentController.text = widget.blog.content;
    selectedTopics = widget.blog.topics;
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
        title: Text('Edit note ${widget.blog.title}'),
        actions: [
          IconButton(onPressed: uploadEditedBlog, icon: Icon(Icons.check)),
        ],
      ),
      body: SingleChildScrollView(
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
                                    ? Theme.of(
                                        context,
                                      ).colorScheme.primary.withOpacity(0.6)
                                    : null,
                                side: selectedTopics.contains(e)
                                    ? BorderSide.none
                                    : Theme.of(context).chipTheme.side,
                                labelStyle: TextStyle(
                                  color: selectedTopics.contains(e)
                                      ? Colors.white
                                      : null,
                                ),

                                label: Text(e),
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
      ),
    );
  }
}
