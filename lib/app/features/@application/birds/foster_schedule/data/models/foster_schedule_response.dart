import 'package:birds_mobile/app/features/@application/birds/birds/models/bird.dart';

class FosterScheduleResponse {
  final bool isSuccess;
  final String message;
  final FosterScheduleData? data;

  FosterScheduleResponse({
    this.isSuccess = true,
    this.message = '',
    this.data,
  });

  factory FosterScheduleResponse.fromJson(Map<String, dynamic> json) {
    return FosterScheduleResponse(
      isSuccess: json['isSuccess'] ?? true,
      message: json['message'] ?? '',
      data: json['data'] != null ? FosterScheduleData.fromJson(json['data']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'isSuccess': isSuccess,
      'message': message,
      if (data != null) 'data': data!.toJson(),
    };
  }
}

class FosterScheduleData {
  final List<FosterScheduleItem> fosterSchedule;
  final List<int> years;
  final String? currentYear;

  FosterScheduleData({
    this.fosterSchedule = const [],
    this.years = const [],
    this.currentYear,
  });

  factory FosterScheduleData.fromJson(Map<String, dynamic> json) {
    return FosterScheduleData(
      fosterSchedule: (json['foster_schedule'] as List?)?.map((e) => FosterScheduleItem.fromJson(e as Map<String, dynamic>)).toList() ??
          (json['fosters'] as List?)?.map((e) => FosterScheduleItem.fromJson(e as Map<String, dynamic>)).toList() ??
          [],
      years: (json['years'] as List?)?.map((e) => e as int).toList() ?? [],
      currentYear: json['current_year']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'foster_schedule': fosterSchedule.map((e) => e.toJson()).toList(),
      'years': years,
      if (currentYear != null) 'current_year': currentYear,
    };
  }
}

class FosterScheduleItem {
  final Bird bird;
  final String? mostRecentLaidEgg;
  final int? daysAgo;
  final String? status;
  final bool isUsed;
  final bool isInBreedingPair;

  FosterScheduleItem({
    required this.bird,
    this.mostRecentLaidEgg,
    this.daysAgo,
    this.status,
    this.isUsed = false,
    this.isInBreedingPair = false,
  });

  factory FosterScheduleItem.fromJson(Map<String, dynamic> json) {
    return FosterScheduleItem(
      bird: Bird.fromJson(json['bird'] as Map<String, dynamic>),
      mostRecentLaidEgg: json['most_recent_laid_egg'] as String?,
      daysAgo: json['days_ago'] as int?,
      status: json['status'] as String?,
      isUsed: json['is_used'] ?? false,
      isInBreedingPair: json['is_in_breeding_pair'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'bird': bird.toJson(),
      'most_recent_laid_egg': mostRecentLaidEgg,
      'days_ago': daysAgo,
      'status': status,
      'is_used': isUsed,
      'is_in_breeding_pair': isInBreedingPair,
    };
  }

  FosterScheduleItem copyWith({
    Bird? bird,
    String? mostRecentLaidEgg,
    int? daysAgo,
    String? status,
    bool? isUsed,
    bool? isInBreedingPair,
  }) {
    return FosterScheduleItem(
      bird: bird ?? this.bird,
      mostRecentLaidEgg: mostRecentLaidEgg ?? this.mostRecentLaidEgg,
      daysAgo: daysAgo ?? this.daysAgo,
      status: status ?? this.status,
      isUsed: isUsed ?? this.isUsed,
      isInBreedingPair: isInBreedingPair ?? this.isInBreedingPair,
    );
  }
}
