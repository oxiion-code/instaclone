class Post {
  final String id;
  final String author;
  final String imageUrl;

  Post({
    required this.id,
    required this.author,
    required this.imageUrl,
  });

  factory Post.fromJson(Map<String, dynamic> json) {
    return Post(
      id: json['id'],
      author: json['author'],
      imageUrl: json['download_url'],
    );
  }
}