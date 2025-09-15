import 'dart:io';

import 'package:hive_flutter/hive_flutter.dart';
import 'package:quintus_tech_assignment/core/entities/blog.dart';
import 'package:quintus_tech_assignment/features/blog/model/blog_model.dart';
import 'package:uuid/uuid.dart';

class BlogRepo {
  final Box _blogBox = Hive.box('blog_box');

  Future<Blog?> uploadBlog({
    required String title,
    required String content,
    required String posterId,
    required List<String> topics,
  }) async {
    await Future.delayed(const Duration(seconds: 1)); // Simulate network delay

    final blogId = Uuid().v4();
    final blog = BlogModel(
      id: blogId,
      title: title,
      posterId: posterId,
      content: content,
      topics: topics,
      updatedAt: DateTime.now(),
    );

    await _blogBox.put(blogId, blog.toJson());
    return blog;
  }

  List<BlogModel> fetchAllBlogsUpdatedAtDescending() {
    final blogs = _blogBox.values
        .map((e) => BlogModel.fromJson(Map<String, dynamic>.from(e)))
        .toList();
    // Sort blogs by updatedAt in descending order
    blogs.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
    return blogs;
  }
}
