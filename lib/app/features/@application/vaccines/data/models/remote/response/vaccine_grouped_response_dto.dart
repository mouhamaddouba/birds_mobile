import '../../../../presentaion/model/vaccine.dart';

class VaccineGroupedResponseDto {
  final VaccineType type;
  final List<VaccineAdministeredGroupDto> administeredGroups;
  final int count;

  VaccineGroupedResponseDto({
    required this.type,
    required this.administeredGroups,
    required this.count,
  });

  factory VaccineGroupedResponseDto.fromJson(Map<String, dynamic> json) {
    return VaccineGroupedResponseDto(
      type: VaccineType.fromJson(json['type']),
      administeredGroups: (json['administeredGroups'] as List? ?? []).map((e) => VaccineAdministeredGroupDto.fromJson(e)).toList(),
      count: json['count'] ?? 0,
    );
  }
}

class VaccineAdministeredGroupDto {
  final String date;
  final List<VaccineNextDueGroupDto> nextDueGroups;
  final int count;

  VaccineAdministeredGroupDto({
    required this.date,
    required this.nextDueGroups,
    required this.count,
  });

  factory VaccineAdministeredGroupDto.fromJson(Map<String, dynamic> json) {
    return VaccineAdministeredGroupDto(
      date: json['administered_date'] ?? '',
      nextDueGroups: (json['nextDueGroups'] as List? ?? []).map((e) => VaccineNextDueGroupDto.fromJson(e)).toList(),
      count: json['count'] ?? 0,
    );
  }
}

class VaccineNextDueGroupDto {
  final String? date;
  final String? datetime;
  final List<Vaccine> records;
  final int count;

  VaccineNextDueGroupDto({
    required this.date,
    required this.datetime,
    required this.records,
    required this.count,
  });

  factory VaccineNextDueGroupDto.fromJson(Map<String, dynamic> json) {
    return VaccineNextDueGroupDto(
      date: json['date'] as String?,
      datetime: json['datetime'] as String?,
      records: (json['records'] as List? ?? []).map((e) => Vaccine.fromJson(e)).toList(),
      count: json['count'] ?? 0,
    );
  }
}
