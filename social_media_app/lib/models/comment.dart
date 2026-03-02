class Comment {
  final String id;
  final String userName;
  final String userImageUrl;
  final String text;
  final DateTime timestamp;
  final List<Comment> replies;
  bool isLiked;

  Comment({
    required this.id,
    required this.userName,
    required this.userImageUrl,
    required this.text,
    required this.timestamp,
    this.replies = const [],
    this.isLiked = false,
  });

  Comment copyWith({List<Comment>? replies, bool? isLiked}) {
    return Comment(
      id: id,
      userName: userName,
      userImageUrl: userImageUrl,
      text: text,
      timestamp: timestamp,
      replies: replies ?? this.replies,
      isLiked: isLiked ?? this.isLiked,
    );
  }
}
