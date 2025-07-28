class Bird {
  final int id;
  final String birdId;
  final String userId;
  final int? sireId;
  final int? damId;
  final int colorId;
  final int hatchYear;
  final String ringNumber;
  final String sex;
  final String status;
  final String? remarks;
  final bool isFoster;
  final String? cageNumber;
  final String? maleRingNumber;
  final String? henRingNumber;
  final String createdAt;
  final String updatedAt;
  final String? deletedAt;
  final List<Marking> markings;
  final PrimaryImage? primaryImage;
  final Color color;

  // final Bird? sire;
  // final Bird? dam;

  Bird({
    required this.id,
    required this.birdId,
    required this.userId,
    this.sireId,
    this.damId,
    required this.colorId,
    required this.hatchYear,
    required this.ringNumber,
    required this.sex,
    required this.status,
    this.remarks,
    required this.isFoster,
    this.cageNumber,
    this.maleRingNumber,
    this.henRingNumber,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    required this.markings,
    this.primaryImage,
    required this.color,
    // this.sire,
    // this.dam,
  });

  Bird.defaultObj()
      : this(
          id: 0,
          birdId: '',
          userId: '',
          sireId: null,
          damId: null,
          colorId: 0,
          hatchYear: 0,
          ringNumber: '',
          sex: '',
          status: '',
          remarks: null,
          isFoster: false,
          cageNumber: null,
          maleRingNumber: null,
          henRingNumber: null,
          createdAt: '',
          updatedAt: '',
          deletedAt: null,
          markings: [],
          primaryImage: null,
          color: Color.defaultObj(),
          // sire: null,
          // dam: null,
        );

  Bird copyWith({
    int? id,
    String? birdId,
    String? userId,
    int? sireId,
    int? damId,
    int? colorId,
    int? hatchYear,
    String? ringNumber,
    String? sex,
    String? status,
    String? remarks,
    bool? isFoster,
    String? cageNumber,
    String? maleRingNumber,
    String? henRingNumber,
    String? createdAt,
    String? updatedAt,
    String? deletedAt,
    List<Marking>? markings,
    PrimaryImage? primaryImage,
    Color? color,
    Bird? sire,
    Bird? dam,
  }) =>
      Bird(
        id: id ?? this.id,
        birdId: birdId ?? this.birdId,
        userId: userId ?? this.userId,
        sireId: sireId ?? this.sireId,
        damId: damId ?? this.damId,
        colorId: colorId ?? this.colorId,
        hatchYear: hatchYear ?? this.hatchYear,
        ringNumber: ringNumber ?? this.ringNumber,
        sex: sex ?? this.sex,
        status: status ?? this.status,
        remarks: remarks ?? this.remarks,
        isFoster: isFoster ?? this.isFoster,
        cageNumber: cageNumber ?? this.cageNumber,
        maleRingNumber: maleRingNumber ?? this.maleRingNumber,
        henRingNumber: henRingNumber ?? this.henRingNumber,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        deletedAt: deletedAt ?? this.deletedAt,
        markings: markings ?? this.markings,
        primaryImage: primaryImage ?? this.primaryImage,
        color: color ?? this.color,
        // sire: sire ?? this.sire,
        // dam: dam ?? this.dam,
      );

  factory Bird.fromJson(Map<String, dynamic> json) {
    return Bird(
      id: int.parse(json['id'].toString()),
      birdId: json['bird_id'] as String,
      userId: json['user_id'] as String,
      sireId: json['sire_id'] == null ? null : int.parse(json['sire_id'].toString()),
      damId: json['dam_id'] == null ? null : int.parse(json['dam_id'].toString()),
      colorId: json['color_id'] == null ? 0 : int.parse(json['color_id'].toString()),
      hatchYear: json['hatch_year'] as int,
      ringNumber: json['ring_number'] as String,
      sex: json['sex'] as String,
      status: json['status'] as String,
      remarks: json['remarks']?.toString(),
      isFoster: json['is_foster'] as bool,
      cageNumber: json['cage_number']?.toString(),
      maleRingNumber: json['male_ring_number']?.toString(),
      henRingNumber: json['hen_ring_number']?.toString(),
      createdAt: json['created_at'] as String,
      updatedAt: json['updated_at'] as String,
      deletedAt: json['deleted_at']?.toString(),
      markings: (json['markings'] as List<dynamic>?)?.map((e) => Marking.fromJson(e as Map<String, dynamic>)).toList() ?? [],
      primaryImage: json['primary_image'] != null ? PrimaryImage.fromJson(json['primary_image'] as Map<String, dynamic>) : null,
      color: Color.fromJson(json['color'] as Map<String, dynamic>),
      // sire: json['sire'] != null ? BirdModel.fromJson(json['sire'] as Map<String, dynamic>) : null,
      // dam: json['dam'] != null ? BirdModel.fromJson(json['dam'] as Map<String, dynamic>) : null,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'bird_id': birdId,
        'user_id': userId,
        'sire_id': sireId,
        'dam_id': damId,
        'color_id': colorId,
        'hatch_year': hatchYear,
        'ring_number': ringNumber,
        'sex': sex,
        'status': status,
        'remarks': remarks,
        'is_foster': isFoster,
        'cage_number': cageNumber,
        'male_ring_number': maleRingNumber,
        'hen_ring_number': henRingNumber,
        'created_at': createdAt,
        'updated_at': updatedAt,
        'deleted_at': deletedAt,
        'markings': markings.map((e) => e.toJson()).toList(),
        'primary_image': primaryImage?.toJson(),
        'color': color.toJson(),
        // 'sire': sire?.toJson(),
        // 'dam': dam?.toJson(),
      };
}

class Marking {
  final int id;
  final Map<String, String> name;
  final String createdAt;
  final String updatedAt;
  final Pivot pivot;

  Marking({
    required this.id,
    required this.name,
    required this.createdAt,
    required this.updatedAt,
    required this.pivot,
  });

  Marking.defaultObj()
      : this(
          id: 0,
          name: {'en': '', 'ar': ''},
          createdAt: '',
          updatedAt: '',
          pivot: Pivot.defaultObj(),
        );

  Marking copyWith({
    int? id,
    Map<String, String>? name,
    String? createdAt,
    String? updatedAt,
    Pivot? pivot,
  }) =>
      Marking(
        id: id ?? this.id,
        name: name ?? this.name,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
        pivot: pivot ?? this.pivot,
      );

  factory Marking.fromJson(Map<String, dynamic> json) {
    Map<String, String> nameMap = {};
    if (json['name'] is Map) {
      (json['name'] as Map).forEach((key, value) {
        nameMap[key.toString()] = value?.toString() ?? '';
      });
    }
    return Marking(
      id: json['id'] as int,
      name: nameMap,
      createdAt: json['created_at'] as String,
      updatedAt: json['updated_at'] as String,
      pivot: Pivot.fromJson(json['pivot'] as Map<String, dynamic>),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'created_at': createdAt,
        'updated_at': updatedAt,
        'pivot': pivot.toJson(),
      };
}

class Pivot {
  final String birdId;
  final String markingId;
  final String createdAt;
  final String updatedAt;

  Pivot({
    required this.birdId,
    required this.markingId,
    required this.createdAt,
    required this.updatedAt,
  });

  Pivot.defaultObj()
      : this(
          birdId: '',
          markingId: '',
          createdAt: '',
          updatedAt: '',
        );

  Pivot copyWith({
    String? birdId,
    String? markingId,
    String? createdAt,
    String? updatedAt,
  }) =>
      Pivot(
        birdId: birdId ?? this.birdId,
        markingId: markingId ?? this.markingId,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );

  factory Pivot.fromJson(Map<String, dynamic> json) {
    return Pivot(
      birdId: json['bird_id'].toString(),
      markingId: json['marking_id'].toString(),
      createdAt: json['created_at'] as String,
      updatedAt: json['updated_at'] as String,
    );
  }

  Map<String, dynamic> toJson() => {
        'bird_id': birdId,
        'marking_id': markingId,
        'created_at': createdAt,
        'updated_at': updatedAt,
      };
}

class PrimaryImage {
  final int id;
  final String birdId;
  final String imagePath;
  final bool isPrimary;
  final String displayOrder;
  final String createdAt;
  final String updatedAt;

  PrimaryImage({
    required this.id,
    required this.birdId,
    required this.imagePath,
    required this.isPrimary,
    required this.displayOrder,
    required this.createdAt,
    required this.updatedAt,
  });

  PrimaryImage.defaultObj()
      : this(
          id: 0,
          birdId: '',
          imagePath: '',
          isPrimary: false,
          displayOrder: '',
          createdAt: '',
          updatedAt: '',
        );

  PrimaryImage copyWith({
    int? id,
    String? birdId,
    String? imagePath,
    bool? isPrimary,
    String? displayOrder,
    String? createdAt,
    String? updatedAt,
  }) =>
      PrimaryImage(
        id: id ?? this.id,
        birdId: birdId ?? this.birdId,
        imagePath: imagePath ?? this.imagePath,
        isPrimary: isPrimary ?? this.isPrimary,
        displayOrder: displayOrder ?? this.displayOrder,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );

  factory PrimaryImage.fromJson(Map<String, dynamic> json) {
    return PrimaryImage(
      id: json['id'] as int,
      birdId: json['bird_id'].toString(),
      imagePath: json['image_path'] as String,
      isPrimary: json['is_primary'] as bool,
      displayOrder: json['display_order'].toString(),
      createdAt: json['created_at'] as String,
      updatedAt: json['updated_at'] as String,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'bird_id': birdId,
        'image_path': imagePath,
        'is_primary': isPrimary,
        'display_order': displayOrder,
        'created_at': createdAt,
        'updated_at': updatedAt,
      };
}

class Color {
  final int id;
  final Map<String, String> name;
  final bool isActive;
  final String createdAt;
  final String updatedAt;

  Color({
    required this.id,
    required this.name,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
  });

  Color.defaultObj()
      : this(
          id: 0,
          name: {'en': '', 'ar': ''},
          isActive: false,
          createdAt: '',
          updatedAt: '',
        );

  Color copyWith({
    int? id,
    Map<String, String>? name,
    bool? isActive,
    String? createdAt,
    String? updatedAt,
  }) =>
      Color(
        id: id ?? this.id,
        name: name ?? this.name,
        isActive: isActive ?? this.isActive,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );

  factory Color.fromJson(Map<String, dynamic> json) {
    Map<String, String> nameMap = {};
    if (json['name'] is Map) {
      (json['name'] as Map).forEach((key, value) {
        nameMap[key.toString()] = value?.toString() ?? '';
      });
    }
    return Color(
      id: json['id'] as int,
      name: nameMap,
      isActive: json['is_active'] as bool,
      createdAt: json['created_at'] as String,
      updatedAt: json['updated_at'] as String,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'is_active': isActive,
        'created_at': createdAt,
        'updated_at': updatedAt,
      };
}
