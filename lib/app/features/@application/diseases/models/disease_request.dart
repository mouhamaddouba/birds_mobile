class DiseaseRequest {
  final List<int>? birdIds;
  final int? id;
  final int? diseaseTypeId;
  final String? diagnosedAt;
  final String? symptoms;
  final String? treatment;
  final String? nextCheckupAt;
  final String? notes;

  DiseaseRequest({
    required this.birdIds,
    required this.id,
    required this.diseaseTypeId,
    required this.diagnosedAt,
    required this.symptoms,
    required this.treatment,
    required this.nextCheckupAt,
    required this.notes,
  });

  factory DiseaseRequest.fromJson(Map<String, dynamic> json) {
    return DiseaseRequest(
      birdIds: (json['bird_ids'] as List<dynamic>?)
          ?.map(
            (item) => item as int,
          )
          .toList(),
      id: json['id'] as int,
      diseaseTypeId: json['disease_type_id'] as int,
      diagnosedAt: json['diagnosed_at'] as String,
      symptoms: json['symptoms'] as String,
      treatment: json['treatment'] as String,
      nextCheckupAt: json['next_checkup_at'] as String,
      notes: json['notes'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (birdIds != null) 'bird_ids': birdIds,
      'id': id,
      'disease_type_id': diseaseTypeId,
      'diagnosed_at': diagnosedAt,
      'symptoms': symptoms,
      'treatment': treatment,
      'next_checkup_at': nextCheckupAt,
      'notes': notes,
    };
  }
}
