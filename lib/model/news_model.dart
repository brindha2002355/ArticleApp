class ArticleModel {
  final String category;
  final String title;
  final String? body;
  final List<String> paragraphs;
  final String heroImage;
  final String authorName;
  final String authorAvatar;
  final String date;
  final int likes;
  final int comments;

  const ArticleModel({
    required this.category,
    required this.title,
    this.body,
    this.paragraphs = const [],
    required this.heroImage,
    required this.authorName,
    required this.authorAvatar,
    required this.date,
    this.likes = 0,
    this.comments = 0,
  });
}

class RelatedArticle {
  final String image;
  final String category;
  final String title;
  final String tags;

  const RelatedArticle({
    required this.image,
    required this.category,
    required this.title,
    required this.tags,
  });
}