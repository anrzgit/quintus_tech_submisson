import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quintus_tech_assignment/core/entities/blog.dart';
import 'package:quintus_tech_assignment/core/utils/calculate_reading_time.dart';
import 'package:quintus_tech_assignment/core/utils/push_page.dart';
import 'package:quintus_tech_assignment/features/blog/bloc/blog_bloc.dart';
import 'package:quintus_tech_assignment/features/blog/view/blog_viewer.dart';

class BlogCard extends StatefulWidget {
  final Blog blog;
  final Color color;
  const BlogCard({super.key, required this.blog, required this.color});

  @override
  State<BlogCard> createState() => _BlogCardState();
}

class _BlogCardState extends State<BlogCard> {
  void _deleteBlog() {
    print('deleting blog ${widget.blog.id}');
    context.read<BlogBloc>().add(DeleteBlogEvent(blogId: widget.blog.id));
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        pushCupertino(context, BlogViewerPage(blog: widget.blog));
      },
      child: Container(
        height: 200,
        margin: const EdgeInsets.all(16).copyWith(bottom: 4),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: widget.color,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: widget.blog.topics
                        .map(
                          (e) => Padding(
                            padding: const EdgeInsets.all(5.0),
                            child: Chip(label: Text(e)),
                          ),
                        )
                        .toList(),
                  ),
                ),
                Text(
                  widget.blog.title,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 30),
                Row(
                  children: [
                    Text('${calcReadingTime(widget.blog.content)} min'),
                    const Spacer(),
                    IconButton(
                      onPressed: _deleteBlog,
                      icon: const Icon(Icons.delete, color: Colors.red),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
