import 'package:quintus_tech_assignment/core/entities/blog.dart';

class BlogModel extends Blog {
  BlogModel({
    required super.id,
    required super.title,
    required super.posterId,
    required super.content,
    required super.topics,
    required super.updatedAt,
    required super.posterName,
  });
  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'title': title,
      'poster_id': posterId,
      'content': content,
      'topics': topics,
      'updated_at': updatedAt.toIso8601String(),
      'poster_name': posterName,
    };
  }

  factory BlogModel.fromJson(Map<String, dynamic> map) {
    return BlogModel(
      id: map['id'] as String,
      title: map['title'] as String,
      posterId: map['poster_id'] as String,
      content: map['content'] as String,
      topics: List<String>.from(map['topics'] ?? []),
      updatedAt: DateTime.parse(map['updated_at'] ?? DateTime.now()),
      posterName: map['poster_name'] as String? ?? 'Unknown',
    );
  }

  BlogModel copyWith({
    String? id,
    String? title,
    String? posterId,
    String? content,
    List<String>? topics,
    DateTime? updatedAt,
    String? posterName,
  }) {
    return BlogModel(
      id: id ?? this.id,
      title: title ?? this.title,
      posterId: posterId ?? this.posterId,
      content: content ?? this.content,
      topics: topics ?? this.topics,
      updatedAt: updatedAt ?? this.updatedAt,
      posterName: posterName ?? this.posterName,
    );
  }

  @override
  String toString() {
    return 'BlogModel(id: $id, title: $title, posterId: $posterId, content: $content, topics: $topics, updatedAt: $updatedAt, posterName: $posterName)';
  }
}
