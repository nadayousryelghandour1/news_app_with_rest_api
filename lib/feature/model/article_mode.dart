class ArticleMode {
  String? title;
  String? author;
  String? description;
  String? urlToImage;
  String? publishedAt;

  ArticleMode({
    required this.author,
    required this.title,
    required this.description,
    required this.publishedAt,
    required this.urlToImage,
  });

  factory ArticleMode.fromJson(Map<String, dynamic> json) {
    return ArticleMode(
      author: json['author'],
      title: json['title'],
      description: json['description'],
      publishedAt: json['publishedAt'],
      urlToImage: json['urlToImage'],
    );
  }
}
