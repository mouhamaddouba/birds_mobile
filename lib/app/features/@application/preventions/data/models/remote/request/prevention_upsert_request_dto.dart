class PreventionUpsertRequestDto {
  final int? id;
  final List<int> birdIds;
  final int preventionTypeId;
  final String administeredAt;
  final String? nextDueDate;
  final String? dosage;
  final String? frequency;
  final String? endDate;
  final String? notes;

  PreventionUpsertRequestDto({
    this.id,
    required this.birdIds,
    required this.preventionTypeId,
    required this.administeredAt,
    this.nextDueDate,
    this.dosage,
    this.frequency,
    this.endDate,
    this.notes,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'bird_ids': birdIds,
      'prevention_type_id': preventionTypeId,
      'administered_at': administeredAt,
      'next_due_date': nextDueDate,
      'dosage': dosage,
      'frequency': frequency,
      'end_date': endDate,
      'notes': notes,
    };
  }
}
