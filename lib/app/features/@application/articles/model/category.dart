class Category {
  final int id;
  final Map<String, String> name;
  final String slug;
  final Map<String, String> description;
  final String articlesCount;
  final String publishedArticlesCount;
  final String createdAt;
  final String updatedAt;

  Category({
    required this.id,
    required this.name,
    required this.slug,
    required this.description,
    required this.articlesCount,
    required this.publishedArticlesCount,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Category.defaultObj() {
    return Category(
      id: 0,
      name: {},
      slug: '',
      description: {},
      articlesCount: '',
      publishedArticlesCount: '',
      createdAt: '',
      updatedAt: '',
    );
  }

  factory Category.fromJson(Map<String, dynamic> json) {
    Map<String, String> nameMap = {};
    if (json['name'] is Map) {
      (json['name'] as Map).forEach((key, value) {
        nameMap[key.toString()] = value?.toString() ?? '';
      });
    }

    Map<String, String> descriptionMap = {};
    if (json['description'] is Map) {
      (json['description'] as Map).forEach((key, value) {
        nameMap[key.toString()] = value?.toString() ?? '';
      });
    }

    return Category(
      id: json['id'],
      name: nameMap,
      slug: json['slug'],
      description: descriptionMap,
      articlesCount: json['articles_count'] ?? '',
      publishedArticlesCount: json['published_articles_count'] ?? '',
      createdAt: json['created_at'] ?? '',
      updatedAt: json['updated_at'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'slug': slug,
      'description': description,
      'articles_count': articlesCount,
      'published_articles_count': publishedArticlesCount,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }
}

// If you want to parse the entire list directly:
class CategoriesResponse {
  final List<Category> categories;

  CategoriesResponse({required this.categories});

  factory CategoriesResponse.fromJson(List<dynamic> json) {
    return CategoriesResponse(
      categories: json.map((e) => Category.fromJson(e)).toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'categories': categories.map((e) => e.toJson()).toList(),
    };
  }
}
