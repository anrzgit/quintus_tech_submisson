import 'package:hive_flutter/hive_flutter.dart';
import 'package:quintus_tech_assignment/core/common/constants.dart';
import 'package:quintus_tech_assignment/core/entities/blog.dart';
import 'package:quintus_tech_assignment/features/blog/model/blog_model.dart';
import 'package:uuid/uuid.dart';

class BlogRepo {
  final Box _blogBox = Hive.box(Constants.blogBox);

  Future<Blog?> uploadBlog({
    required String title,
    required String content,
    required String posterId,
    required List<String> topics,
    required String posterName,
  }) async {
    await Future.delayed(const Duration(seconds: 1));

    final blogId = Uuid().v4();
    final blog = BlogModel(
      id: blogId,
      title: title,
      posterId: posterId,
      content: content,
      topics: topics,
      updatedAt: DateTime.now(),
      posterName: posterName,
    );

    print('Blog created: ${blog.toString()}');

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

  Future<void> deleteAllBlogs() async {
    await _blogBox.clear();
  }

  Future<void> deleteBlog(String blogId) async {
    await _blogBox.delete(blogId);
  }

  Future<void> editBlog({
    required String id,
    required String title,
    required String content,
    required List<String> topics,
  }) async {
    final existingBlogData = _blogBox.get(id);

    if (existingBlogData == null) {
      throw Exception('Blog not found and cannot be edited.');
    }

    final existingBlog = BlogModel.fromJson(
      Map<String, dynamic>.from(existingBlogData),
    );

    final updatedBlog = BlogModel(
      id: id,
      posterId: existingBlog.posterId,
      posterName: existingBlog.posterName,
      title: title,
      content: content,
      topics: topics,
      updatedAt: DateTime.now(), // Set a new update timestamp
    );

    await _blogBox.put(id, updatedBlog.toJson());
  }

  List<BlogModel> searchBlogs({required String query}) {
    if (query.isEmpty) {
      return [];
    }
    final allBlogs = _blogBox.values
        .map((e) => BlogModel.fromJson(Map<String, dynamic>.from(e)))
        .toList();

    final filteredBlogs = allBlogs.where((blog) {
      return blog.title.toLowerCase().contains(query.toLowerCase());
    }).toList();

    // sort by date
    filteredBlogs.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));

    return filteredBlogs;
  }

  Future<List<BlogModel>> fetchBlogsByIds(List<String> ids) async {
    await Future.delayed(const Duration(seconds: 1));
    final blogs = <BlogModel>[];
    for (final id in ids) {
      // Use the efficient .get() method for each ID
      final blogData = _blogBox.get(id);
      if (blogData != null) {
        blogs.add(BlogModel.fromJson(Map<String, dynamic>.from(blogData)));
      }
    }
    // Sort the results by date for consistent ordering
    blogs.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
    return blogs;
  }
}
