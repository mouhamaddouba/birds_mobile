import 'category.dart';

class ArticleResponse {
  final int currentPage;
  final List<Article> data;

  ArticleResponse({
    required this.currentPage,
    required this.data,
  });

  factory ArticleResponse.fromJson(Map<String, dynamic> json) {
    return ArticleResponse(
      currentPage: json['current_page'],
      data: (json['data'] as List).map((item) => Article.fromJson(item)).toList(),
    );
  }
}

class Article {
  final int id;
  final Map<String, String> title;
  final String slug;
  final Map<String, String> content;
  final Map<String, String>? excerpt;
  final String imageUrl;
  final bool isPublished;
  final Category category;
  final Author author;
  final String createdAt;
  final String updatedAt;

  Article({
    required this.id,
    required this.title,
    required this.slug,
    required this.content,
    required this.excerpt,
    required this.imageUrl,
    required this.isPublished,
    required this.category,
    required this.author,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Article.defaultObj() {
    return Article(
      id: 0,
      title: {},
      slug: '',
      content: {},
      excerpt: {},
      imageUrl: '',
      isPublished: false,
      category: Category.defaultObj(),
      author: Author.defaultObj(),
      createdAt: '',
      updatedAt: '',
    );
  }

  factory Article.fromJson(Map<String, dynamic> json) {
    Map<String, String> titleMap = {};
    if (json['title'] is Map) {
      (json['title'] as Map).forEach((key, value) {
        titleMap[key.toString()] = value?.toString() ?? '';
      });
    }

    Map<String, String> excerptMap = {};
    if (json['excerpt'] is Map) {
      (json['excerpt'] as Map).forEach((key, value) {
        excerptMap[key.toString()] = value?.toString() ?? '';
      });
    }

    Map<String, String> contentMap = {};
    if (json['content'] is Map) {
      (json['content'] as Map).forEach((key, value) {
        contentMap[key.toString()] = value?.toString() ?? '';
      });
    }

    return Article(
      id: json['id'],
      title: titleMap,
      slug: json['slug'],
      content: contentMap,
      excerpt: excerptMap,
      imageUrl: json['image_url'],
      isPublished: json['is_published'] ?? false,
      category: Category.fromJson(json['category']),
      author: Author.fromJson(json['author']),
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }
}

class Author {
  final int id;
  final String name;

  Author({
    required this.id,
    required this.name,
  });

  factory Author.defaultObj() {
    return Author(id: 0, name: '');
  }

  factory Author.fromJson(Map<String, dynamic> json) {
    return Author(
      id: json['id'],
      name: json['name'],
    );
  }
}
