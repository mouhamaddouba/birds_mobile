import 'package:birds_mobile/app/features/@application/dashboard/presentation/dashboard/models/color/color_model.dart';

class PedigreeNode {
  final int id;
  final String ringNumber;
  final String sex;
  final int hatchYear;
  final String color;
  final ColorModel? colorModifier;
  final String status;
  final int generation;
  final int? cageNumber;
  final String? imagePath;
  final Map<String, String>? colorNameMap;
  final PedigreeNode? sire;
  final PedigreeNode? dam;

  PedigreeNode({
    required this.id,
    required this.ringNumber,
    required this.sex,
    required this.hatchYear,
    required this.color,
    required this.colorModifier,
    required this.status,
    required this.generation,
    this.cageNumber,
    this.imagePath,
    this.colorNameMap,
    this.sire,
    this.dam,
  });

  factory PedigreeNode.fromJson(Map<String, dynamic> json) {
    String colorValue = '';
    Map<String, String>? colorNameMap;
    if (json['color'] is String) {
      colorValue = json['color'];
    } else if (json['color'] is Map) {
      final colorMap = json['color'] as Map<String, dynamic>;
      final name = colorMap['name'];
      if (name is Map) {
        colorNameMap = Map<String, String>.from(
          name.map((key, value) => MapEntry(key.toString(), value.toString())),
        );
        colorValue = colorNameMap['en'] ?? colorNameMap['ar'] ?? '';
      } else if (name is String) {
        colorValue = name;
      }
    }

    return PedigreeNode(
      id: json['id'] ?? 0,
      ringNumber: json['ring_number'] ?? '',
      sex: json['sex'] ?? '',
      hatchYear: json['hatch_year'] ?? 0,
      color: colorValue,
      colorModifier: json['color_modifier'] != null ? ColorModel.fromJson(json['color_modifier'] as Map<String, dynamic>) : null,
      status: json['status'] ?? '',
      generation: json['generation'] ?? 0,
      cageNumber: json['cage_number'],
      imagePath: json['image_path'],
      colorNameMap: colorNameMap,
      sire: json['sire'] != null ? PedigreeNode.fromJson(json['sire'] as Map<String, dynamic>) : null,
      dam: json['dam'] != null ? PedigreeNode.fromJson(json['dam'] as Map<String, dynamic>) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'ring_number': ringNumber,
      'sex': sex,
      'hatch_year': hatchYear,
      'color': color,
      'color_modifier': colorModifier?.toJson(),
      'status': status,
      'generation': generation,
      'cage_number': cageNumber,
      'image_path': imagePath,
      'sire': sire?.toJson(),
      'dam': dam?.toJson(),
    };
  }

  factory PedigreeNode.defaultObj() {
    return PedigreeNode(
      id: 0,
      ringNumber: '',
      sex: '',
      hatchYear: 0,
      color: '',
      colorModifier: null,
      status: '',
      generation: 0,
      cageNumber: null,
      imagePath: null,
    );
  }
}
