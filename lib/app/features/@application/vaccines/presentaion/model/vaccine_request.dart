// vaccination_request.dart

class VaccineRequest {
  final List<int> birdIds;
  final int vaccineTypeId;
  final DateTime administeredAt;
  final DateTime nextDueDate;
  final String? notes;

  VaccineRequest({
    required this.birdIds,
    required this.vaccineTypeId,
    required this.administeredAt,
    required this.nextDueDate,
    this.notes,
  });

  // Factory from JSON
  factory VaccineRequest.fromJson(Map<String, dynamic> json) {
    final birdIdsList = json['bird_ids'] as List?;
    return VaccineRequest(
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
      'bird_ids': birdIds,
      'vaccine_type_id': vaccineTypeId,
      'administered_at': administeredAt.toIso8601String().split('T').first, // فقط التاريخ بدون وقت
      'next_due_date': nextDueDate.toIso8601String().split('T').first,
      'notes': notes,
    };
  }

  // Copy with
  VaccineRequest copyWith({
    List<int>? birdIds,
    int? vaccineTypeId,
    DateTime? administeredAt,
    DateTime? nextDueDate,
    String? notes,
  }) {
    return VaccineRequest(
      birdIds: birdIds ?? this.birdIds,
      vaccineTypeId: vaccineTypeId ?? this.vaccineTypeId,
      administeredAt: administeredAt ?? this.administeredAt,
      nextDueDate: nextDueDate ?? this.nextDueDate,
      notes: notes ?? this.notes,
    );
  }

  @override
  String toString() {
    return 'VaccinationRequest{birdIds: $birdIds, vaccineTypeId: $vaccineTypeId, administeredAt: $administeredAt, nextDueDate: $nextDueDate, notes: $notes}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is VaccineRequest &&
        birdIds == other.birdIds &&
        vaccineTypeId == other.vaccineTypeId &&
        administeredAt == other.administeredAt &&
        nextDueDate == other.nextDueDate &&
        notes == other.notes;
  }

  @override
  int get hashCode {
    return Object.hash(birdIds, vaccineTypeId, administeredAt, nextDueDate, notes);
  }
}