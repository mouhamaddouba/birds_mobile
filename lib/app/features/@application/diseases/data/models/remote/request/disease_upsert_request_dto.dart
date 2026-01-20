class DiseaseUpsertRequestDto {
  final int? id;
  final List<int> birdIds;
  final int diseaseTypeId;
  final String diagnosedAt;
  final String symptoms;
  final String treatment;
  final String? dosage;
  final String? frequency;
  final String? nextCheckupAt;
  final String? endDate;
  final String? notes;

  DiseaseUpsertRequestDto({
    this.id,
    required this.birdIds,
    required this.diseaseTypeId,
    required this.diagnosedAt,
    required this.symptoms,
    required this.treatment,
    this.dosage,
    this.frequency,
    this.nextCheckupAt,
    this.endDate,
    this.notes,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'bird_ids': birdIds,
      'disease_type_id': diseaseTypeId,
      'diagnosed_at': diagnosedAt,
      'symptoms': symptoms,
      'treatment': treatment,
      'dosage': dosage,
      'frequency': frequency,
      'next_checkup_at': nextCheckupAt,
      'end_date': endDate,
      'notes': notes,
    };
  }
}
