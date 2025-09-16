class Blog {
  final String id;
  final String title;
  final String posterId;
  final String content;
  final List<String> topics;
  final DateTime updatedAt;
  final String? posterName;

  const Blog({
    required this.id,
    required this.title,
    required this.posterId,
    required this.content,
    required this.topics,
    required this.updatedAt,
    required this.posterName,
  });
}
