import '../../../dashboard/presentation/dashboard/models/color/color_model.dart';

class Bird {
  final int id;
  final String birdId;
  final String userId;
  final int? sireId;
  final int? damId;
  final int colorId;
  final int? colorModifierId;
  final int hatchYear;
  final String ringNumber;
  final String sex;
  final String status;
  final String? remarks;
  final bool isFoster;
  final List<String>? eggDates;
  final int? cageNumber;
  final String? maleRingNumber;
  final String? henRingNumber;
  final String createdAt;
  final String updatedAt;
  final String? deletedAt;

  final List<Marking> markings;
  final List<Pattern> patterns;
  final Image? primaryImage;
  final ColorModel? color;
  final ColorModel? colorModifier;
  final List<Image> images;

  final Bird? sire;
  final Bird? dam;

  Bird({
    required this.id,
    required this.birdId,
    required this.userId,
    required this.sireId,
    required this.damId,
    required this.colorId,
    required this.colorModifierId,
    required this.hatchYear,
    required this.ringNumber,
    required this.sex,
    required this.status,
    required this.remarks,
    required this.isFoster,
    required this.eggDates,
    required this.cageNumber,
    required this.maleRingNumber,
    required this.henRingNumber,
    required this.createdAt,
    required this.updatedAt,
    required this.deletedAt,
    required this.markings,
    required this.patterns,
    required this.primaryImage,
    required this.color,
    required this.colorModifier,
    required this.images,
    required this.sire,
    required this.dam,
  });

  factory Bird.fromJson(
    Map<String, dynamic> json,
  ) {
    return Bird(
      id: json['id'] ?? 0,
      birdId: json['bird_id'] ?? '',
      userId: json['user_id'] ?? '',
      sireId: json['sire_id'],
      damId: json['dam_id'],
      colorId: json['color_id'] ?? 1,
      colorModifierId: json['color_modifier_id'],
      hatchYear: json['hatch_year'] ?? DateTime.now().year,
      ringNumber: json['ring_number'] ?? '',
      sex: json['sex'] ?? '',
      status: json['status'] ?? '',
      remarks: json['remarks'],
      isFoster: json['is_foster'] ?? false,
      eggDates: (json['egg_dates'] as List?)?.cast<String>(),
      cageNumber: json['cage_number'],
      maleRingNumber: json['male_ring_number'],
      henRingNumber: json['hen_ring_number'],
      createdAt: json['created_at'] ?? DateTime.now().toIso8601String(),
      updatedAt: json['updated_at'] ?? DateTime.now().toIso8601String(),
      deletedAt: json['deleted_at'],
      markings: (json['markings'] as List?)
              ?.map(
                (e) => Marking.fromJson(
                  e,
                ),
              )
              .toList() ??
          [],
      patterns: (json['patterns'] as List?)
              ?.map(
                (e) => Pattern.fromJson(
                  e,
                ),
              )
              .toList() ??
          [],
      primaryImage: json['primary_image'] != null
          ? Image.fromJson(
              json['primary_image'],
            )
          : null,
      color: json['color'] != null
          ? ColorModel.fromJson(
              json['color'],
            )
          : ColorModel.defaultObj(),
      colorModifier: json['color_modifier'] != null
          ? ColorModel.fromJson(
              json['color_modifier'],
            )
          : null,
      images: json['images'] != null
          ? (json['images'] as List)
              .map(
                (e) => Image.fromJson(
                  e,
                ),
              )
              .toList()
          : [],
      sire: json['sire'] != null
          ? Bird.fromJson(
              json['sire'],
            )
          : null,
      dam: json['dam'] != null
          ? Bird.fromJson(
              json['dam'],
            )
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'bird_id': birdId,
      'user_id': userId,
      'sire_id': sireId,
      'dam_id': damId,
      'color_id': colorId,
      'color_modifier_id': colorModifierId,
      'hatch_year': hatchYear,
      'ring_number': ringNumber,
      'sex': sex,
      'status': status,
      'remarks': remarks,
      'is_foster': isFoster,
      'egg_dates': eggDates,
      'cage_number': cageNumber,
      'male_ring_number': maleRingNumber,
      'hen_ring_number': henRingNumber,
      'created_at': createdAt,
      'updated_at': updatedAt,
      'deleted_at': deletedAt,
      'markings': markings.map((e) => e.toJson()).toList(),
      'patterns': patterns.map((e) => e.toJson()).toList(),
      'primary_image': primaryImage?.toJson(),
      'color': color?.toJson(),
      'color_modifier': colorModifier?.toJson(),
      'images': images.map((e) => e.toJson()).toList(),
      'sire': sire?.toJson(),
      'dam': dam?.toJson(),
    };
  }

  // 🔁 copyWith method
  Bird copyWith({
    int? id,
    String? birdId,
    String? userId,
    int? sireId,
    int? damId,
    int? colorId,
    int? colorModifierId,
    int? hatchYear,
    String? ringNumber,
    String? sex,
    String? status,
    String? remarks,
    bool? isFoster,
    List<String>? eggDates,
    int? cageNumber,
    String? maleRingNumber,
    String? henRingNumber,
    String? createdAt,
    String? updatedAt,
    String? deletedAt,
    List<Marking>? markings,
    List<Pattern>? patterns,
    Image? primaryImage,
    ColorModel? color,
    ColorModel? colorModifier,
    List<Image>? images,
    Bird? sire,
    Bird? dam,
  }) {
    return Bird(
      id: id ?? this.id,
      birdId: birdId ?? this.birdId,
      userId: userId ?? this.userId,
      sireId: sireId ?? this.sireId,
      damId: damId ?? this.damId,
      colorId: colorId ?? this.colorId,
      colorModifierId: colorModifierId ?? this.colorModifierId,
      hatchYear: hatchYear ?? this.hatchYear,
      ringNumber: ringNumber ?? this.ringNumber,
      sex: sex ?? this.sex,
      status: status ?? this.status,
      remarks: remarks ?? this.remarks,
      isFoster: isFoster ?? this.isFoster,
      eggDates: eggDates ?? this.eggDates,
      cageNumber: cageNumber ?? this.cageNumber,
      maleRingNumber: maleRingNumber ?? this.maleRingNumber,
      henRingNumber: henRingNumber ?? this.henRingNumber,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      markings: markings ?? this.markings,
      patterns: patterns ?? this.patterns,
      primaryImage: primaryImage ?? this.primaryImage,
      color: color ?? this.color,
      colorModifier: colorModifier ?? this.colorModifier,
      images: images ?? this.images,
      sire: sire ?? this.sire,
      dam: dam ?? this.dam,
    );
  }

  factory Bird.defaultObj() => Bird(
        id: 0,
        birdId: '',
        userId: '',
        colorId: 1,
        colorModifierId: null,
        hatchYear: DateTime.now().year,
        ringNumber: '',
        sex: '',
        status: '',
        isFoster: false,
        eggDates: null,
        createdAt: DateTime.now().toIso8601String(),
        updatedAt: DateTime.now().toIso8601String(),
        markings: [],
        patterns: [],
        color: null,
        colorModifier: null,
        sire: null,
        dam: null,
        remarks: null,
        cageNumber: null,
        maleRingNumber: null,
        henRingNumber: null,
        deletedAt: null,
        primaryImage: null,
        images: [],
        damId: null,
        sireId: null,
      );
}

class Marking {
  final int id;
  final Map<String, String> name;
  final String createdAt;
  final String updatedAt;
  final Map<String, dynamic> pivot;

  Marking({
    required this.id,
    required this.name,
    required this.createdAt,
    required this.updatedAt,
    required this.pivot,
  });

  factory Marking.fromJson(
    Map<String, dynamic> json,
  ) {
    return Marking(
      id: json['id'],
      name: Map<String, String>.from(
        json['name'],
      ),
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      pivot: json['pivot'] ?? {},
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name, // Map<String, String>
      'created_at': createdAt,
      'updated_at': updatedAt,
      'pivot': pivot, // Map<String, dynamic>
    };
  }

  Marking copyWith({
    int? id,
    Map<String, String>? name,
    String? createdAt,
    String? updatedAt,
    Map<String, dynamic>? pivot,
  }) {
    return Marking(
      id: id ?? this.id,
      name: name ?? this.name,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      pivot: pivot ?? this.pivot,
    );
  }

  static Marking get defaultObj => Marking(
        id: 0,
        name: {},
        createdAt: DateTime.now().toIso8601String(),
        updatedAt: DateTime.now().toIso8601String(),
        pivot: {},
      );

  static List<Marking> fromKey(
    List<Marking> markings,
    List<int> ids,
  ) =>
      markings
          .where(
            (element) => ids.contains(element.id),
          )
          .toList();
}

class Pattern {
  final int id;
  final Map<String, String> name;
  final Map<String, dynamic> pivot;

  Pattern({
    required this.id,
    required this.name,
    required this.pivot,
  });

  factory Pattern.fromJson(
    Map<String, dynamic> json,
  ) {
    return Pattern(
      id: json['id'],
      name: Map<String, String>.from(
        json['name'],
      ),
      pivot: json['pivot'] ?? {},
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name, // Map<String, String>
      'pivot': pivot, // Map<String, dynamic>
    };
  }

  Pattern copyWith({
    int? id,
    Map<String, String>? name,
    String? createdAt,
    String? updatedAt,
    Map<String, dynamic>? pivot,
  }) {
    return Pattern(
      id: id ?? this.id,
      name: name ?? this.name,
      pivot: pivot ?? this.pivot,
    );
  }

  static Pattern get defaultObj => Pattern(
        id: 0,
        name: {},
        pivot: {},
      );

  static List<Pattern> fromKey(
    List<Pattern> patterns,
    List<int> ids,
  ) =>
      patterns
          .where(
            (element) => ids.contains(
              element.id,
            ),
          )
          .toList();
}

class Image {
  final int id;
  final String birdId;
  final String imagePath;
  final bool isPrimary;
  final String displayOrder;
  final String createdAt;
  final String updatedAt;

  Image({
    required this.id,
    required this.birdId,
    required this.imagePath,
    required this.isPrimary,
    required this.displayOrder,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Image.fromJson(
    Map<String, dynamic> json,
  ) {
    return Image(
      id: json['id'],
      birdId: json['bird_id'],
      imagePath: json['image_path'],
      isPrimary: json['is_primary'],
      displayOrder: json['display_order'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'bird_id': birdId,
      'image_path': imagePath,
      'is_primary': isPrimary,
      'display_order': displayOrder,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }

  Image copyWith({
    int? id,
    String? birdId,
    String? imagePath,
    bool? isPrimary,
    String? displayOrder,
    String? createdAt,
    String? updatedAt,
  }) {
    return Image(
      id: id ?? this.id,
      birdId: birdId ?? this.birdId,
      imagePath: imagePath ?? this.imagePath,
      isPrimary: isPrimary ?? this.isPrimary,
      displayOrder: displayOrder ?? this.displayOrder,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  static Image get defaultObj => Image(
        id: 0,
        birdId: '',
        imagePath: '',
        isPrimary: true,
        displayOrder: '1',
        createdAt: DateTime.now().toIso8601String(),
        updatedAt: DateTime.now().toIso8601String(),
      );
}

// class Color {
//   final int id;
//   final Map<String, String> name;
//   final bool isActive;
//   final String createdAt;
//   final String updatedAt;
//
//   Color({
//     required this.id,
//     required this.name,
//     required this.isActive,
//     required this.createdAt,
//     required this.updatedAt,
//   });
//
//   factory Color.fromJson(Map<String, dynamic> json) {
//     return Color(
//       id: json['id'],
//       name: Map<String, String>.from(json['name']),
//       isActive: json['is_active'],
//       createdAt: json['created_at'],
//       updatedAt: json['updated_at'],
//     );
//   }
//
//   Map<String, dynamic> toJson() {
//     return {
//       'id': id,
//       'name': name, // Map<String, String>
//       'is_active': isActive,
//       'created_at': createdAt,
//       'updated_at': updatedAt,
//     };
//   }
//
//   Color copyWith({
//     int? id,
//     Map<String, String>? name,
//     bool? isActive,
//     String? createdAt,
//     String? updatedAt,
//   }) {
//     return Color(
//       id: id ?? this.id,
//       name: name ?? this.name,
//       isActive: isActive ?? this.isActive,
//       createdAt: createdAt ?? this.createdAt,
//       updatedAt: updatedAt ?? this.updatedAt,
//     );
//   }
//
//   static Color get defaultObj => Color(
//         id: 0,
//         name: {},
//         isActive: true,
//         createdAt: DateTime.now().toIso8601String(),
//         updatedAt: DateTime.now().toIso8601String(),
//       );
// }
