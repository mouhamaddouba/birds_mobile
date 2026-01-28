import 'package:collection/collection.dart';

import '../../birds/birds/models/bird.dart';

class Disease {
  final int? id;
  final int? birdId;
  final int? diseaseTypeId;
  final DateTime? diagnosedAt;
  final String? symptoms;
  final String? treatment;
  final String? dosage;
  final String? frequency;
  final DateTime? nextCheckupAt;
  final DateTime? endDate;
  final String? notes;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final Bird? bird;
  final DiseaseType? diseaseType;

  Disease({
    required this.id,
    required this.birdId,
    required this.diseaseTypeId,
    required this.diagnosedAt,
    required this.symptoms,
    required this.treatment,
    required this.dosage,
    required this.frequency,
    required this.nextCheckupAt,
    required this.endDate,
    required this.notes,
    required this.createdAt,
    required this.updatedAt,
    required this.bird,
    required this.diseaseType,
  });

  factory Disease.fromJson(Map<String, dynamic> json) {
    return Disease(
      id: json['id'] is int ? json['id'] : (int.tryParse('${json['id']}') ?? 0),
      birdId: int.tryParse('${json['bird_id']}') ?? 0,
      diseaseTypeId: int.tryParse('${json['disease_type_id']}') ?? 0,
      diagnosedAt: json['diagnosed_at'] != null ? DateTime.tryParse(json['diagnosed_at']) : null,
      symptoms: json['symptoms'] as String? ?? '',
      treatment: json['treatment'] as String? ?? '',
      dosage: json['dosage'] as String?,
      frequency: json['frequency'] as String?,
      nextCheckupAt: json['next_checkup_at'] != null ? DateTime.tryParse(json['next_checkup_at']) : null,
      endDate: json['end_date'] != null ? DateTime.tryParse(json['end_date']) : null,
      notes: json['notes'] as String?,
      createdAt: json['created_at'] != null ? DateTime.tryParse(json['created_at']) : null,
      updatedAt: json['updated_at'] != null ? DateTime.tryParse(json['updated_at']) : null,
      bird: json['bird'] != null ? Bird.fromJson(json['bird']) : null,
      diseaseType: json['disease_type'] != null ? DiseaseType.fromJson(json['disease_type']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'bird_id': birdId.toString(),
      'disease_type_id': diseaseTypeId.toString(),
      'diagnosed_at': diagnosedAt?.toIso8601String(),
      'symptoms': symptoms,
      'treatment': treatment,
      'dosage': dosage,
      'frequency': frequency,
      'next_checkup_at': nextCheckupAt?.toIso8601String(),
      'end_date': endDate?.toIso8601String(),
      'notes': notes,
      'created_at': createdAt?.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
      'bird': bird?.toJson(),
      'disease_type': diseaseType?.toJson(),
    };
  }

  // ✅ copyWith
  Disease copyWith({
    int? id,
    int? birdId,
    int? diseaseTypeId,
    DateTime? diagnosedAt,
    bool clearDiagnosedAt = false,
    String? symptoms,
    String? treatment,
    String? dosage,
    String? frequency,
    DateTime? nextCheckupAt,
    bool clearCheckupAt = false,
    DateTime? endDate,
    bool clearEndDate = false,
    String? notes,
    DateTime? createdAt,
    DateTime? updatedAt,
    Bird? bird,
    bool clearBird = false,
    DiseaseType? diseaseType,
  }) {
    return Disease(
      id: id ?? this.id,
      birdId: birdId ?? this.birdId,
      diseaseTypeId: diseaseTypeId ?? this.diseaseTypeId,
      diagnosedAt: clearDiagnosedAt ? null : diagnosedAt ?? this.diagnosedAt,
      symptoms: symptoms ?? this.symptoms,
      treatment: treatment ?? this.treatment,
      dosage: dosage ?? this.dosage,
      frequency: frequency ?? this.frequency,
      nextCheckupAt: clearCheckupAt ? null : nextCheckupAt ?? this.nextCheckupAt,
      endDate: clearEndDate ? null : endDate ?? this.endDate,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      bird: clearBird ? null : bird ?? this.bird,
      diseaseType: diseaseType ?? this.diseaseType,
    );
  }

  // ✅ defaultObj
  static Disease defaultObj() {
    return Disease(
      id: null,
      birdId: null,
      diseaseTypeId: null,
      diagnosedAt: null,
      symptoms: null,
      treatment: null,
      dosage: null,
      frequency: null,
      nextCheckupAt: null,
      endDate: null,
      notes: null,
      createdAt: null,
      updatedAt: null,
      bird: null,
      diseaseType: null,
    );
  }
}

class DiseaseType {
  final int id;
  final Map<String, String> name;
  final Map<String, String> description;
  final DateTime createdAt;
  final DateTime updatedAt;

  DiseaseType({
    required this.id,
    required this.name,
    required this.description,
    required this.createdAt,
    required this.updatedAt,
  });

  factory DiseaseType.fromJson(Map<String, dynamic> json) {
    return DiseaseType(
      id: json['id'] ?? 0,
      name: {
        'en': (json['name']?['en'] as String?) ?? '',
        'ar': (json['name']?['ar'] as String?) ?? '',
      },
      description: {
        'en': (json['description']?['en'] as String?) ?? '',
        'ar': (json['description']?['ar'] as String?) ?? '',
      },
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  // ✅ copyWith
  DiseaseType copyWith({
    int? id,
    Map<String, String>? name,
    Map<String, String>? description,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return DiseaseType(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  // ✅ defaultObj
  static DiseaseType defaultObj() {
    return DiseaseType(
      id: 0,
      name: {},
      description: {},
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
  }

  factory DiseaseType.fromKey(
    List<DiseaseType> diseaseTypes,
    int id,
  ) =>
      diseaseTypes.firstWhereOrNull(
        (element) => element.id == id,
      ) ??
      DiseaseType.defaultObj();
}
