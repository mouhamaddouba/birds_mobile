class VaccineUpsertRequestDto {
  final int? id;
  final List<int> birdIds;
  final int vaccineTypeId;
  final String dateAdministered;
  final String? nextDueDate;
  final String? frequency;
  final String? endDate;
  final String? notes;

  VaccineUpsertRequestDto({
    this.id,
    required this.birdIds,
    required this.vaccineTypeId,
    required this.dateAdministered,
    this.nextDueDate,
    this.frequency,
    this.endDate,
    this.notes,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'bird_ids': birdIds,
      'vaccine_type_id': vaccineTypeId,
      'date_administered': dateAdministered,
      'next_due_date': nextDueDate,
      'frequency': frequency,
      'end_date': endDate,
      'notes': notes,
    };
  }
}
