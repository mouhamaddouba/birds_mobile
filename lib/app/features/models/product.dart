import 'package:bird_matching_app/app/features/@application/dashboard/presentation/dashboard/models/color/color_model.dart';
import 'package:bird_matching_app/app/features/@application/dashboard/presentation/dashboard/models/marking/marking_model.dart';
import 'package:bird_matching_app/app/features/@application/dashboard/presentation/dashboard/models/parent/parent_model.dart';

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
  final int? parentId;
  final Bird? bird;
  final int? markingId;
  final MarkingModel? marking;
  final int? colorId;
  final ColorModel? colorModel;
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
    this.parentId,
    this.bird,
    this.markingId,
    this.marking,
    this.colorId,
    this.colorModel,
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
    int? parentId,
    Bird? bird,
    bool clearCollection = false,
    int? markingId,
    MarkingModel? marking,
    bool clearBranch = false,
    int? colorId,
    ColorModel? colorModel,
    bool clearColor = false,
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
        parentId: clearCollection ? null : parentId ?? this.parentId,
        bird: clearCollection ? null : bird ?? this.bird,
        markingId: clearBranch ? null : markingId ?? this.markingId,
        marking: clearBranch ? null : marking ?? this.marking,
        colorId: clearColor ? null : colorId ?? this.colorId,
        colorModel: clearColor ? null : colorModel ?? this.colorModel,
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
      parentId: json['collection_id'],
      bird: json['bird'] != null ? Bird.fromJson(json['bird']) : null,
      markingId: json['branch_id'],
      marking: json['marking'] != null ? MarkingModel.fromJson(json['marking']) : null,
      colorId: json['repo_id'],
      colorModel: json['color'] != null ? ColorModel.fromJson(json['color']) : null,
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
        'collection_id': parentId,
        'branch_id': markingId,
        'marking': marking?.toJson(),
        'repo_id': colorId,
        'colorModel': colorModel?.toJson(),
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
