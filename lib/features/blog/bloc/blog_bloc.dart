import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:quintus_tech_assignment/core/entities/blog.dart';
import 'package:quintus_tech_assignment/core/error/failures.dart';
import 'package:quintus_tech_assignment/features/blog/repo/blog_repo.dart';

part 'blog_event.dart';
part 'blog_state.dart';

class BlogBloc extends Bloc<BlogEvent, BlogState> {
  final BlogRepo _blogRepo;
  BlogBloc({required BlogRepo blogRepo})
    : _blogRepo = blogRepo,
      super(BlogInitial()) {
    on<BlogUploadEvent>(_uploadBlogRequested);
    on<FetchAllBlogsEvent>(_fetchAllBlogs);
    on<DeleteAllBlogsEvent>(_deleteAllBlogs);
    on<DeleteBlogEvent>(_deleteBlog);
    on<EditBlogEvent>(_editBlog);
    on<SearchBlogsEvent>(_onSearchBlogs);
    on<FetchFavoriteBlogsEvent>(_onFetchFavoriteBlogs);
  }

  void _uploadBlogRequested(
    BlogUploadEvent event,
    Emitter<BlogState> emit,
  ) async {
    emit(BlogLoading());
    try {
      final blog = await _blogRepo.uploadBlog(
        title: event.title,
        content: event.content,
        posterId: event.posterId,
        topics: event.topics,
        posterName: event.posterName,
      );
      if (blog != null) {
        emit(BlogUploadSuccess());
      } else {
        emit(BlogFailure(error: 'Blog upload failed unexpectedly.'));
      }
    } catch (e) {
      emit(BlogFailure(error: e.toString()));
    }
  }

  void _fetchAllBlogs(FetchAllBlogsEvent event, Emitter<BlogState> emit) {
    emit(BlogLoading());
    try {
      final blogs = _blogRepo.fetchAllBlogsUpdatedAtDescending();
      emit(BlogDisplaySuccess(blogs: blogs));
    } catch (e) {
      emit(BlogFailure(error: e.toString()));
    }
  }

  void _deleteAllBlogs(DeleteAllBlogsEvent event, Emitter<BlogState> emit) {
    emit(BlogLoading());
    try {
      _blogRepo.deleteAllBlogs();
      emit(BlogInitial());
    } catch (e) {
      emit(BlogFailure(error: e.toString()));
    }
  }

  void _deleteBlog(DeleteBlogEvent event, Emitter<BlogState> emit) async {
    emit(BlogLoading());
    try {
      await _blogRepo.deleteBlog(event.blogId);
      final blogs = _blogRepo.fetchAllBlogsUpdatedAtDescending();
      emit(BlogDisplaySuccess(blogs: blogs));
    } catch (e) {
      emit(BlogFailure(error: e.toString()));
    }
  }

  void _editBlog(EditBlogEvent event, Emitter<BlogState> emit) async {
    emit(BlogLoading());
    try {
      await _blogRepo.editBlog(
        id: event.id,
        title: event.title,
        content: event.content,
        topics: event.topics,
      );
      // You can re-use BlogUploadSuccess as the outcome is that a blog has been successfully saved
      emit(BlogUploadSuccess());
    } catch (e) {
      emit(BlogFailure(error: e.toString()));
    }
  }

  void _onSearchBlogs(SearchBlogsEvent event, Emitter<BlogState> emit) {
    emit(BlogLoading()); // Show a loader while searching
    try {
      final filteredBlogs = _blogRepo.searchBlogs(query: event.query);
      emit(BlogDisplaySuccess(blogs: filteredBlogs));
    } catch (e) {
      emit(BlogFailure(error: e.toString()));
    }
  }

  void _onFetchFavoriteBlogs(
    FetchFavoriteBlogsEvent event,
    Emitter<BlogState> emit,
  ) async {
    emit(BlogLoading());
    try {
      // If the list of IDs is empty, emit a success state with an empty list
      if (event.blogIds.isEmpty) {
        emit(FavoriteBlogsDisplaySuccess(blogs: []));
        return;
      }

      final blogs = await _blogRepo.fetchBlogsByIds(event.blogIds);
      emit(FavoriteBlogsDisplaySuccess(blogs: blogs));
    } catch (e) {
      emit(BlogFailure(error: e.toString()));
    }
  }
}
