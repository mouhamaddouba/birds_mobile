class ColorModel {
  final int id;
  final Map<String, String> name;
  final bool isActive;

  ColorModel({
    required this.id,
    required this.name,
    required this.isActive,
  });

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
