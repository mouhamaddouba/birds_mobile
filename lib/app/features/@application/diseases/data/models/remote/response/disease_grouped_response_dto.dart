import '../../../../models/disease.dart';

class DiseaseGroupedResponseDto {
  final DiseaseType type;
  final List<DiseaseAdministeredGroupDto> administeredGroups;
  final int count;

  DiseaseGroupedResponseDto({
    required this.type,
    required this.administeredGroups,
    required this.count,
  });

  factory DiseaseGroupedResponseDto.fromJson(Map<String, dynamic> json) {
    return DiseaseGroupedResponseDto(
      type: DiseaseType.fromJson(json['type']),
      administeredGroups: (json['administeredGroups'] as List? ?? []).map((e) => DiseaseAdministeredGroupDto.fromJson(e)).toList(),
      count: json['count'] ?? 0,
    );
  }
}

class DiseaseAdministeredGroupDto {
  final String date;
  final List<DiseaseNextDueGroupDto> nextDueGroups;
  final int count;

  DiseaseAdministeredGroupDto({
    required this.date,
    required this.nextDueGroups,
    required this.count,
  });

  factory DiseaseAdministeredGroupDto.fromJson(Map<String, dynamic> json) {
    return DiseaseAdministeredGroupDto(
      date: json['administered_date'] ?? '',
      nextDueGroups: (json['nextDueGroups'] as List? ?? []).map((e) => DiseaseNextDueGroupDto.fromJson(e)).toList(),
      count: json['count'] ?? 0,
    );
  }
}

class DiseaseNextDueGroupDto {
  final String date;
  final String datetime;
  final List<Disease> records;
  final int count;

  DiseaseNextDueGroupDto({
    required this.date,
    required this.datetime,
    required this.records,
    required this.count,
  });

  factory DiseaseNextDueGroupDto.fromJson(Map<String, dynamic> json) {
    return DiseaseNextDueGroupDto(
      date: json['date'] ?? '',
      datetime: json['datetime'] ?? '',
      records: (json['records'] as List? ?? []).map((e) => Disease.fromJson(e)).toList(),
      count: json['count'] ?? 0,
    );
  }
}
