class PreventionRequest {
  final int? id;
  final List<int> birdIds;
  final int preventionTypeId;
  final DateTime administeredAt;
  final DateTime nextDueDate;
  final String dosage;
  final String? notes;

  PreventionRequest({
    required this.id,
    required this.birdIds,
    required this.preventionTypeId,
    required this.administeredAt,
    required this.nextDueDate,
    required this.dosage,
    required this.notes,
  });

  factory PreventionRequest.fromJson(Map<String, dynamic> json) {
    final birdIdsList = json['bird_ids'] as List?;
    return PreventionRequest(
      id: json['id'],
      birdIds: birdIdsList?.map((e) => e as int).toList() ?? [],
      preventionTypeId: json['prevention_type_id'] as int,
      administeredAt: DateTime.parse(json['administered_at'] as String),
      nextDueDate: DateTime.parse(json['next_due_date'] as String),
      dosage: json['dosage'] as String,
      notes: json['notes'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'bird_ids': birdIds
          .map(
            (e) => e,
          )
          .toList(),
      'prevention_type_id': preventionTypeId,
      'administered_at': administeredAt.toIso8601String(),
      'next_due_date': nextDueDate.toIso8601String(),
      'dosage': dosage,
      'notes': notes,
    };
  }

  PreventionRequest copyWith({
    int? id,
    List<int>? birdIds,
    int? preventionTypeId,
    DateTime? administeredAt,
    DateTime? nextDueDate,
    String? dosage,
    String? notes,
  }) {
    return PreventionRequest(
      id: id ?? this.id,
      birdIds: birdIds ?? this.birdIds,
      preventionTypeId: preventionTypeId ?? this.preventionTypeId,
      administeredAt: administeredAt ?? this.administeredAt,
      nextDueDate: nextDueDate ?? this.nextDueDate,
      dosage: dosage ?? this.dosage,
      notes: notes ?? this.notes,
    );
  }
}
