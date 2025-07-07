class ProductCollection {
  final int id;
  final Map<String, String> name;
  final Map<String, String?> description;
  final String slug;
  final int active;
  final String? image;
  final String createdAt;
  final String updatedAt;

  // Derived fields
  late final String nameFirst = _extractFirst(name);
  late final String? descriptionFirst = _extractFirstNullable(description);

  ProductCollection({
    required this.id,
    required this.name,
    required this.description,
    required this.slug,
    required this.active,
    required this.image,
    required this.createdAt,
    required this.updatedAt,
  });

  factory ProductCollection.fromJson(Map<String, dynamic> json) {
    // Parse 'name' field
    Map<String, String> nameMap = {};
    if (json['name'] is Map) {
      (json['name'] as Map).forEach((key, value) {
        nameMap[key.toString()] = value?.toString() ?? '';
      });
    }

    // Parse 'description' field (can have null values)
    Map<String, String?> descriptionMap = {};
    if (json['description'] is Map) {
      (json['description'] as Map).forEach((key, value) {
        descriptionMap[key.toString()] = value?.toString();
      });
    }

    return ProductCollection(
      id: json['id'],
      name: nameMap,
      description: descriptionMap,
      slug: json['slug'],
      active: json['active'],
      image: json['image'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'slug': slug,
      'active': active,
      'image': image,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }

  // Helper to extract first non-null value from a map
  String _extractFirst(Map<String, String> map) {
    if (map.isEmpty) return '';
    return map.values.firstWhere((value) => value.isNotEmpty, orElse: () => '');
  }

  // Helper for nullable maps like description
  String? _extractFirstNullable(Map<String, String?> map) {
    if (map.isEmpty) return null;
    return map.values.firstWhere((value) => value != null && value.isNotEmpty,
        orElse: () => null);
  }
}