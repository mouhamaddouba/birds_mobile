import 'package:collection/collection.dart';

import '../../birds/birds/models/bird.dart';

class Prevention {
  final int? id;
  final int birdId;
  final int preventionTypeId;
  final DateTime? administeredAt;
  final DateTime? nextDueDate;
  final String dosage;
  final String? notes;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final Bird? bird;
  final PreventionType? preventionType;
  final String? frequency;
  final DateTime? endDate;

  Prevention({
    required this.id,
    required this.birdId,
    required this.preventionTypeId,
    required this.administeredAt,
    required this.nextDueDate,
    required this.dosage,
    required this.notes,
    required this.createdAt,
    required this.updatedAt,
    required this.bird,
    required this.preventionType,
    this.frequency,
    this.endDate,
  });

  factory Prevention.fromJson(Map<String, dynamic> json) {
    return Prevention(
      id: json['id'] as int?,
      birdId: int.tryParse('${json['bird_id']}') ?? 0,
      preventionTypeId: int.tryParse('${json['prevention_type_id']}') ?? 0,
      administeredAt: json['administered_at'] != null ? DateTime.tryParse(json['administered_at']) : null,
      nextDueDate: json['next_due_date'] != null ? DateTime.tryParse(json['next_due_date']) : null,
      dosage: json['dosage'] as String? ?? '',
      notes: json['notes'] as String?,
      createdAt: json['created_at'] != null ? DateTime.tryParse(json['created_at']) : null,
      updatedAt: json['updated_at'] != null ? DateTime.tryParse(json['updated_at']) : null,
      bird: json['bird'] != null ? Bird.fromJson(json['bird']) : null,
      preventionType: json['prevention_type'] != null ? PreventionType.fromJson(json['prevention_type']) : null,
      frequency: json['frequency'] as String?,
      endDate: json['end_date'] != null ? DateTime.tryParse(json['end_date']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'bird_id': birdId.toString(),
      'prevention_type_id': preventionTypeId.toString(),
      'administered_at': administeredAt?.toIso8601String(),
      'next_due_date': nextDueDate?.toIso8601String(),
      'dosage': dosage,
      'notes': notes,
      'created_at': createdAt?.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
      'bird': bird?.toJson(),
      'prevention_type': preventionType?.toJson(),
      'frequency': frequency,
      'end_date': endDate?.toIso8601String(),
    };
  }

  Prevention copyWith({
    int? id,
    int? birdId,
    int? preventionTypeId,
    DateTime? administeredAt,
    bool clearAdministeredAt = false,
    DateTime? nextDueDate,
    bool clearNextDueDate = false,
    String? dosage,
    String? notes,
    DateTime? createdAt,
    DateTime? updatedAt,
    Bird? bird,
    bool clearBird = false,
    PreventionType? preventionType,
    String? frequency,
    DateTime? endDate,
    bool clearEndDate = false,
  }) {
    return Prevention(
      id: id ?? this.id,
      birdId: birdId ?? this.birdId,
      preventionTypeId: preventionTypeId ?? this.preventionTypeId,
      administeredAt: clearAdministeredAt ? null : administeredAt ?? this.administeredAt,
      nextDueDate: clearNextDueDate ? null : nextDueDate ?? this.nextDueDate,
      dosage: dosage ?? this.dosage,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      bird: clearBird ? null : bird ?? this.bird,
      preventionType: preventionType ?? this.preventionType,
      frequency: frequency ?? this.frequency,
      endDate: clearEndDate ? null : endDate ?? this.endDate,
    );
  }

  static Prevention defaultObj() {
    return Prevention(
      id: null,
      birdId: 1,
      preventionTypeId: 1,
      administeredAt: null,
      nextDueDate: null,
      dosage: '',
      notes: null,
      createdAt: null,
      updatedAt: null,
      bird: null,
      preventionType: null,
      frequency: null,
      endDate: null,
    );
  }
}

class PageLink {
  final String? url;
  final String label;
  final bool active;

  PageLink({
    required this.url,
    required this.label,
    required this.active,
  });

  factory PageLink.fromJson(Map<String, dynamic> json) {
    return PageLink(
      url: json['url'] as String?,
      label: json['label'] ?? '',
      active: json['active'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'url': url,
      'label': label,
      'active': active,
    };
  }
}

class PreventionType {
  final int id;
  final Map<String, String> name;
  final Map<String, String> description;
  final DateTime createdAt;
  final DateTime updatedAt;

  PreventionType({
    required this.id,
    required this.name,
    required this.description,
    required this.createdAt,
    required this.updatedAt,
  });

  factory PreventionType.fromJson(Map<String, dynamic> json) {
    return PreventionType(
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

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'description': description,
        'created_at': createdAt.toIso8601String(),
        'updated_at': updatedAt.toIso8601String(),
      };

  PreventionType copyWith({
    int? id,
    Map<String, String>? name,
    Map<String, String>? description,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return PreventionType(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  static PreventionType defaultObj() {
    return PreventionType(
      id: 0,
      name: {},
      description: {},
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
  }

  factory PreventionType.fromKey(
    List<PreventionType> preventionType,
    int? id,
  ) =>
      preventionType.firstWhereOrNull(
        (element) => element.id == id,
      ) ??
      PreventionType.defaultObj();
}
