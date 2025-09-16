part of 'blog_bloc.dart';

sealed class BlogEvent {}

final class BlogUploadEvent extends BlogEvent {
  final String title;
  final String content;
  final String posterId;
  final List<String> topics;
  final String posterName;

  BlogUploadEvent({
    required this.title,
    required this.content,
    required this.posterId,
    required this.topics,
    required this.posterName,
  });
}

final class FetchAllBlogsEvent extends BlogEvent {}

final class DeleteBlogEvent extends BlogEvent {
  final String blogId;
  DeleteBlogEvent({required this.blogId});
}

final class DeleteAllBlogsEvent extends BlogEvent {}

final class EditBlogEvent extends BlogEvent {
  final String id;
  final String title;
  final String content;
  final List<String> topics;

  EditBlogEvent({
    required this.id,
    required this.title,
    required this.content,
    required this.topics,
  });
}

final class SearchBlogsEvent extends BlogEvent {
  final String query;
  SearchBlogsEvent({required this.query});
}

final class FetchFavoriteBlogsEvent extends BlogEvent {
  final List<String> blogIds;
  FetchFavoriteBlogsEvent({required this.blogIds});
}
