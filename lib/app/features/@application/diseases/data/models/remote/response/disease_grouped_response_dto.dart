import '../../../../models/disease.dart';

class DiseaseGroupedResponseDto {
  final DiseaseType type;
  final List<DiseaseDiagnosedGroupDto> diagnosedGroups;
  final int count;

  DiseaseGroupedResponseDto({
    required this.type,
    required this.diagnosedGroups,
    required this.count,
  });

  factory DiseaseGroupedResponseDto.fromJson(Map<String, dynamic> json) {
    return DiseaseGroupedResponseDto(
      type: DiseaseType.fromJson(json['type']),
      diagnosedGroups: (json['diagnosedGroups'] as List? ?? []).map((e) => DiseaseDiagnosedGroupDto.fromJson(e)).toList(),
      count: json['count'] ?? 0,
    );
  }
}

class DiseaseDiagnosedGroupDto {
  final String date;
  final List<DiseaseNextDosageGroupDto> nextDosageGroups;
  final int count;

  DiseaseDiagnosedGroupDto({
    required this.date,
    required this.nextDosageGroups,
    required this.count,
  });

  factory DiseaseDiagnosedGroupDto.fromJson(Map<String, dynamic> json) {
    return DiseaseDiagnosedGroupDto(
      date: json['diagnosed_date'] ?? '',
      nextDosageGroups: (json['nextDosageGroups'] as List? ?? []).map((e) => DiseaseNextDosageGroupDto.fromJson(e)).toList(),
      count: json['count'] ?? 0,
    );
  }
}

class DiseaseNextDosageGroupDto {
  final String? date;
  final String? datetime;
  final List<Disease> records;
  final int count;

  DiseaseNextDosageGroupDto({
    required this.date,
    required this.datetime,
    required this.records,
    required this.count,
  });

  factory DiseaseNextDosageGroupDto.fromJson(Map<String, dynamic> json) {
    return DiseaseNextDosageGroupDto(
      date: json['date'] as String?,
      datetime: json['datetime'] as String?,
      records: (json['records'] as List? ?? []).map((e) => Disease.fromJson(e)).toList(),
      count: json['count'] ?? 0,
    );
  }
}
