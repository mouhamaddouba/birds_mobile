// vaccination_request.dart

class VaccineRequest {
  final int? id;
  final List<int> birdIds;
  final int vaccineTypeId;
  final DateTime administeredAt;
  final DateTime nextDueDate;
  final String? notes;

  VaccineRequest({
    required this.id,
    required this.birdIds,
    required this.vaccineTypeId,
    required this.administeredAt,
    required this.nextDueDate,
    required this.notes,
  });

  // Factory from JSON
  factory VaccineRequest.fromJson(Map<String, dynamic> json) {
    final birdIdsList = json['bird_ids'] as List?;
    return VaccineRequest(
      id: json['id'],
      birdIds: birdIdsList?.map((e) => e as int).toList() ?? [],
      vaccineTypeId: json['vaccine_type_id'] as int,
      administeredAt: DateTime.parse(json['administered_at'] as String),
      nextDueDate: DateTime.parse(json['next_due_date'] as String),
      notes: json['notes'] as String?,
    );
  }

  // Convert to JSON (Map)
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'bird_ids': birdIds
          .map(
            (e) => e,
          )
          .toList(),
      'vaccine_type_id': vaccineTypeId,
      'administered_at': administeredAt.toIso8601String(),
      'next_due_date': nextDueDate.toIso8601String(),
      'notes': notes,
    };
  }

  // Copy with
  VaccineRequest copyWith({
    int? id,
    List<int>? birdIds,
    int? vaccineTypeId,
    DateTime? administeredAt,
    DateTime? nextDueDate,
    String? notes,
  }) {
    return VaccineRequest(
      id: id ?? this.id,
      birdIds: birdIds ?? this.birdIds,
      vaccineTypeId: vaccineTypeId ?? this.vaccineTypeId,
      administeredAt: administeredAt ?? this.administeredAt,
      nextDueDate: nextDueDate ?? this.nextDueDate,
      notes: notes ?? this.notes,
    );
  }
}
