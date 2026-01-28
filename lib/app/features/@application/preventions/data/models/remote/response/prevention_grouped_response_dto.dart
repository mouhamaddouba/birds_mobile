import '../../../../models/prevention.dart';

class PreventionGroupedResponseDto {
  final PreventionType type;
  final List<PreventionAdministeredGroupDto> administeredGroups;
  final int count;

  PreventionGroupedResponseDto({
    required this.type,
    required this.administeredGroups,
    required this.count,
  });

  factory PreventionGroupedResponseDto.fromJson(Map<String, dynamic> json) {
    return PreventionGroupedResponseDto(
      type: PreventionType.fromJson(json['type']),
      administeredGroups: (json['administeredGroups'] as List? ?? []).map((e) => PreventionAdministeredGroupDto.fromJson(e)).toList(),
      count: json['count'] ?? 0,
    );
  }
}

class PreventionAdministeredGroupDto {
  final String date;
  final List<PreventionNextDueGroupDto> nextDueGroups;
  final int count;

  PreventionAdministeredGroupDto({
    required this.date,
    required this.nextDueGroups,
    required this.count,
  });

  factory PreventionAdministeredGroupDto.fromJson(Map<String, dynamic> json) {
    return PreventionAdministeredGroupDto(
      date: json['administered_date'] ?? '',
      nextDueGroups: (json['nextDueGroups'] as List? ?? []).map((e) => PreventionNextDueGroupDto.fromJson(e)).toList(),
      count: json['count'] ?? 0,
    );
  }
}

class PreventionNextDueGroupDto {
  final String? date;
  final String? datetime;
  final List<Prevention> records;
  final int count;

  PreventionNextDueGroupDto({
    required this.date,
    required this.datetime,
    required this.records,
    required this.count,
  });

  factory PreventionNextDueGroupDto.fromJson(Map<String, dynamic> json) {
    return PreventionNextDueGroupDto(
      date: json['date'] as String?,
      datetime: json['datetime'] as String?,
      records: (json['records'] as List? ?? []).map((e) => Prevention.fromJson(e)).toList(),
      count: json['count'] ?? 0,
    );
  }
}
