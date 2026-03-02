import 'user.dart';

class Post {
  final User user;
  final String imageUrl;
  final String caption;
  final int likes;
  final int comments;

  const Post({
    required this.user,
    required this.imageUrl,
    required this.caption,
    required this.likes,
    required this.comments,
  });
}
