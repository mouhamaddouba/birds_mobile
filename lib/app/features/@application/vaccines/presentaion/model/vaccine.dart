import 'package:birds_mobile/app/core/extensions/string_extensions.dart';
import 'package:collection/collection.dart';

import '../../../birds/birds/models/bird.dart';

class Vaccine {
  final int? id;
  final int? birdId;
  final int? vaccineTypeId;
  final DateTime? dateAdministered;
  final DateTime? nextDueDate;
  final String? notes;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final Bird? bird;
  final VaccineType? vaccineType;
  final String? frequency;
  final DateTime? endDate;

  Vaccine({
    required this.id,
    required this.birdId,
    required this.vaccineTypeId,
    required this.dateAdministered,
    required this.nextDueDate,
    required this.notes,
    required this.createdAt,
    required this.updatedAt,
    required this.bird,
    required this.vaccineType,
    this.frequency,
    this.endDate,
  });

  factory Vaccine.fromJson(Map<String, dynamic> json) {
    return Vaccine(
      id: json['id'] as int?,
      birdId: int.tryParse(json['bird_id'] ?? ''),
      vaccineTypeId: int.tryParse(json['vaccine_type_id'] ?? ''),
      dateAdministered: json['date_administered'] == null ? null : (json['date_administered'] as String).parseToDateTime,
      nextDueDate: json['next_due_date'] == null ? null : (json['next_due_date'] as String).parseToDateTime,
      notes: json['notes'] as String?,
      createdAt: json['created_at'] == null ? null : (json['created_at'] as String).parseToDateTime,
      updatedAt: json['updated_at'] == null ? null : (json['updated_at'] as String).parseToDateTime,
      bird: json['bird'] != null ? Bird.fromJson(json['bird']) : null,
      vaccineType: json['vaccine_type'] != null ? VaccineType.fromJson(json['vaccine_type']) : null,
      frequency: json['frequency'] as String?,
      endDate: json['end_date'] == null ? null : (json['end_date'] as String).parseToDateTime,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'bird_id': birdId?.toString(),
      'vaccine_type_id': vaccineTypeId?.toString(),
      'date_administered': dateAdministered?.toIso8601String(),
      'next_due_date': nextDueDate?.toIso8601String(),
      'notes': notes,
      'created_at': createdAt?.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
      'bird': bird?.toJson(),
      'vaccine_type': vaccineType?.toJson(),
      'frequency': frequency,
      'end_date': endDate?.toIso8601String(),
    };
  }

  // ✅ copyWith
  Vaccine copyWith({
    int? id,
    int? birdId,
    int? vaccineTypeId,
    DateTime? dateAdministered,
    bool clearDateAdministered = false,
    DateTime? nextDueDate,
    bool clearNextDueDate = false,
    String? notes,
    DateTime? createdAt,
    DateTime? updatedAt,
    Bird? bird,
    bool clearBird = false,
    VaccineType? vaccineType,
    String? frequency,
    DateTime? endDate,
    bool clearEndDate = false,
  }) {
    return Vaccine(
      id: id ?? this.id,
      birdId: birdId ?? this.birdId,
      vaccineTypeId: vaccineTypeId ?? this.vaccineTypeId,
      dateAdministered: clearDateAdministered ? null : dateAdministered ?? this.dateAdministered,
      nextDueDate: clearNextDueDate ? null : nextDueDate ?? this.nextDueDate,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      bird: clearBird ? null : bird ?? this.bird,
      vaccineType: vaccineType ?? this.vaccineType,
      frequency: frequency ?? this.frequency,
      endDate: clearEndDate ? null : endDate ?? this.endDate,
    );
  }

  // ✅ defaultObj
  static Vaccine defaultObj() {
    return Vaccine(
      id: null,
      birdId: null,
      vaccineTypeId: null,
      dateAdministered: null,
      nextDueDate: null,
      notes: null,
      createdAt: null,
      updatedAt: null,
      bird: null,
      vaccineType: null,
      frequency: null,
      endDate: null,
    );
  }
}

class VaccineType {
  final int? id;
  final Map<String, String> name;
  final Map<String, String> description;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  VaccineType({
    required this.id,
    required this.name,
    required this.description,
    required this.createdAt,
    required this.updatedAt,
  });

  factory VaccineType.fromJson(Map<String, dynamic> json) {
    return VaccineType(
      id: json['id'] as int?,
      name: {
        'en': (json['name']?['en'] as String?) ?? '',
        'ar': (json['name']?['ar'] as String?) ?? '',
      },
      description: {
        'en': (json['description']?['en'] as String?) ?? '',
        'ar': (json['description']?['ar'] as String?) ?? '',
      },
      createdAt: DateTime.tryParse(json['created_at'] ?? ''),
      updatedAt: DateTime.tryParse(json['updated_at'] ?? ''),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'created_at': createdAt?.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }

  // ✅ copyWith
  VaccineType copyWith({
    int? id,
    Map<String, String>? name,
    Map<String, String>? description,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return VaccineType(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  // ✅ defaultObj
  static VaccineType defaultObj() {
    return VaccineType(
      id: null,
      name: {},
      description: {},
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
  }

  factory VaccineType.fromKey(
    List<VaccineType> vaccineTypes,
    int? id,
  ) =>
      vaccineTypes.firstWhereOrNull(
        (element) => element.id == id,
      ) ??
      VaccineType.defaultObj();
}
