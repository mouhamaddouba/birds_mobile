class ColorModel {
  final int id;
  final Map<String, String> name;
  final bool isActive;

  ColorModel({
    required this.id,
    required this.name,
    required this.isActive,
  });

  ColorModel.defaultObj() : this(id: 0, name: {'ar': '', 'en': ''}, isActive: true);

  ColorModel copyWith({
    int? id,
    Map<String, String>? name,
    bool? isActive,
  }) =>
      ColorModel(
        id: id ?? this.id,
        name: name ?? this.name,
        isActive: isActive ?? this.isActive,
      );

  factory ColorModel.fromJson(Map<String, dynamic> json) {
    return ColorModel(
      id: json['id'] as int,
      name: Map<String, String>.from(json['name'] as Map),
      isActive: json['is_active'] as bool,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'is_active': isActive,
      };
}
