import 'package:bird_matching_app/app/features/models/product_collection.dart';
import 'package:bird_matching_app/app/features/models/repo.dart';

import 'branch.dart';

class ProductImage {
  final String image;

  ProductImage({
    required this.image,
  });

  factory ProductImage.fromJson(Map<String, dynamic> json) {
    return ProductImage(image: json['image']);
  }

  Map<String, dynamic> toJson() => {'image': image};
}

class Product {
  final int? id;
  final int? collectionId;
  final ProductCollection? collection;
  final int? branchId;
  final Branch? branch;
  final int? repoId;
  final Repo? repo;
  final Map<String, String?>? nameMap;
  final String name;
  final String slug;
  final Map<String, String?>? descriptionMap;
  final String description;
  final int active;
  final int showInMain;
  final String? image;
  final String color;
  final String count;
  final String code;
  final int reservedAmount;
  final String createdAt;
  final String updatedAt;
  final List<ProductImage> images;

  Product({
    required this.id,
    this.collectionId,
    this.collection,
    this.branchId,
    this.branch,
    this.repoId,
    this.repo,
    this.nameMap,
    this.name = '',
    required this.slug,
    this.descriptionMap,
    this.description = '',
    required this.active,
    required this.showInMain,
    this.image,
    required this.color,
    required this.count,
    required this.code,
    required this.reservedAmount,
    required this.createdAt,
    required this.updatedAt,
    this.images = const <ProductImage>[],
  });

  factory Product.defaultObject() {
    return Product(
      id: null,
      name: '',
      slug: '',
      description: '',
      active: 0,
      showInMain: 0,
      color: '',
      count: '',
      code: '',
      reservedAmount: 0,
      createdAt: '',
      updatedAt: '',
    );
  }

  Product copyWith({
    int? id,
    int? collectionId,
    ProductCollection? collection,
    bool clearCollection = false,
    int? branchId,
    Branch? branch,
    bool clearBranch = false,
    int? repoId,
    Repo? repo,
    bool clearRepo = false,
    Map<String, String?>? nameMap,
    String? name,
    String? slug,
    Map<String, String?>? descriptionMap,
    String? description,
    int? active,
    int? showInMain,
    String? image,
    String? color,
    String? count,
    String? code,
    int? reservedAmount,
    String? createdAt,
    String? updatedAt,
    List<ProductImage>? images,
  }) =>
      Product(
        id: id ?? this.id,
        collectionId: clearCollection ? null : collectionId ?? this.collectionId,
        collection: clearCollection ? null : collection ?? this.collection,
        branchId: clearBranch ? null : branchId ?? this.branchId,
        branch: clearBranch ? null : branch ?? this.branch,
        repoId: clearRepo ? null : repoId ?? this.repoId,
        repo: clearRepo ? null : repo ?? this.repo,
        nameMap: nameMap ?? this.nameMap,
        name: name ?? this.name,
        slug: slug ?? this.slug,
        descriptionMap: descriptionMap ?? this.descriptionMap,
        description: description ?? this.description,
        active: active ?? this.active,
        showInMain: showInMain ?? this.showInMain,
        image: image ?? this.image,
        color: color ?? this.color,
        count: count ?? this.count,
        code: code ?? this.code,
        reservedAmount: reservedAmount ?? this.reservedAmount,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        images: images ?? this.images,
      );

  factory Product.fromJson(
    Map<String, dynamic> json,
  ) {
    return Product(
      id: json['id'],
      collectionId: json['collection_id'],
      collection: json['collection'] != null ? ProductCollection.fromJson(json['collection']) : null,
      branchId: json['branch_id'],
      branch: json['branch'] != null ? Branch.fromJson(json['branch']) : null,
      repoId: json['repo_id'],
      repo: json['repo'] != null ? Repo.fromJson(json['repo']) : null,
      nameMap: Map<String, String>.from(json['name'] ?? {}),
      name: Map<String, String>.from(json['name'] ?? {}).values.firstOrNull ?? '',
      slug: json['slug'],
      descriptionMap: Map<String, String?>.from(json['description'] ?? {}),
      description: Map<String, String?>.from(json['description'] ?? {}).values.firstOrNull ?? '',
      active: json['active'],
      showInMain: json['show_in_main'],
      image: json['image'],
      color: json['color'] ?? '',
      count: json['count']?.toString() ?? '',
      code: json['code'],
      reservedAmount: json['reserved_amount'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      images: json['images'] != null
          ? List<ProductImage>.from(
              json['images'].map(
                (x) => ProductImage.fromJson(
                  x,
                ),
              ),
            )
          : <ProductImage>[],
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'collection_id': collectionId,
        'branch_id': branchId,
        'branch': branch?.toJson(),
        'repo_id': repoId,
        'repo': repo?.toJson(),
        'name': nameMap,
        'slug': slug,
        'description': descriptionMap,
        'active': active,
        'show_in_main': showInMain,
        'image': image,
        'color': color,
        'count': count,
        'code': code,
        'reserved_amount': reservedAmount,
        'created_at': createdAt,
        'updated_at': updatedAt,
        'images': images.map((e) => e.toJson()).toList(),
      };

  List<String> getImages() => [
        if (image != null) image!,
        ...images.map(
          (e) => e.image,
        ),
      ]; //images
}
