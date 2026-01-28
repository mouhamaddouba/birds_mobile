class VaccineUpsertRequestDto {
  final int? id;
  final List<int> birdIds;
  final int vaccineTypeId;
  final String administeredAt;
  final String? frequency;
  final String? endDate;
  final String? notes;

  VaccineUpsertRequestDto({
    this.id,
    required this.birdIds,
    required this.vaccineTypeId,
    required this.administeredAt,
    this.frequency,
    this.endDate,
    this.notes,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'bird_ids': birdIds,
      'vaccine_type_id': vaccineTypeId,
      'administered_at': administeredAt, // Fixed: API expects 'administered_at'
      'frequency': frequency,
      'end_date': endDate,
      'notes': notes,
    };
  }
}
