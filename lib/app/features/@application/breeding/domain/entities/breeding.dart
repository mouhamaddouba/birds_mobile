import 'package:birds_mobile/app/features/@application/birds/birds/models/bird.dart';

class Breeding {
  final int id;
  final int breedingSeason;
  final String boxNumber;
  final int cockBirdId;
  final int henBirdId;
  final String pairStatus;
  final String? matingDate;
  final String? firstEggDate;
  final String? secondEggDate;
  final String? firstEggHatchDate;
  final String? secondEggHatchDate;
  final int? firstEggFosterId;
  final int? secondEggFosterId;
  final String? healthObservations;
  final String? behaviorNotes;
  final String? compatibilityNotes;
  final String? notes;
  final int youngstersCount;

  final Bird? cockBird;
  final Bird? henBird;
  final Bird? firstEggFoster;
  final Bird? secondEggFoster;
  final Bird? youngster1;
  final Bird? youngster2;

  Breeding({
    required this.id,
    required this.breedingSeason,
    required this.boxNumber,
    required this.cockBirdId,
    required this.henBirdId,
    required this.pairStatus,
    this.matingDate,
    this.firstEggDate,
    this.secondEggDate,
    this.firstEggHatchDate,
    this.secondEggHatchDate,
    this.firstEggFosterId,
    this.secondEggFosterId,
    this.healthObservations,
    this.behaviorNotes,
    this.compatibilityNotes,
    this.notes,
    this.youngstersCount = 0,
    this.cockBird,
    this.henBird,
    this.firstEggFoster,
    this.secondEggFoster,
    this.youngster1,
    this.youngster2,
  });

  factory Breeding.defaultObj() => Breeding(
        id: 0,
        breedingSeason: DateTime.now().year,
        boxNumber: '',
        cockBirdId: 0,
        henBirdId: 0,
        pairStatus: '',
      );

  Breeding copyWith({
    int? id,
    int? breedingSeason,
    String? boxNumber,
    int? cockBirdId,
    int? henBirdId,
    String? pairStatus,
    String? matingDate,
    bool clearMatingDate = false,
    String? firstEggDate,
    bool clearFirstEggDate = false,
    String? secondEggDate,
    bool clearSecondEggDate = false,
    String? firstEggHatchDate,
    bool clearFirstEggHatchDate = false,
    String? secondEggHatchDate,
    bool clearSecondEggHatchDate = false,
    int? firstEggFosterId,
    bool clearFirstEggFosterId = false,
    int? secondEggFosterId,
    bool clearSecondEggFosterId = false,
    String? healthObservations,
    bool clearHealthObservations = false,
    String? behaviorNotes,
    bool clearBehaviorNotes = false,
    String? compatibilityNotes,
    bool clearCompatibilityNotes = false,
    String? notes,
    bool clearNotes = false,
    int? youngstersCount,
    Bird? cockBird,
    Bird? henBird,
    Bird? firstEggFoster,
    bool clearFirstEggFoster = false,
    Bird? secondEggFoster,
    bool clearSecondEggFoster = false,
    Bird? youngster1,
    Bird? youngster2,
  }) {
    return Breeding(
      id: id ?? this.id,
      breedingSeason: breedingSeason ?? this.breedingSeason,
      boxNumber: boxNumber ?? this.boxNumber,
      cockBirdId: cockBirdId ?? this.cockBirdId,
      henBirdId: henBirdId ?? this.henBirdId,
      pairStatus: pairStatus ?? this.pairStatus,
      matingDate: clearMatingDate ? null : (matingDate ?? this.matingDate),
      firstEggDate: clearFirstEggDate ? null : (firstEggDate ?? this.firstEggDate),
      secondEggDate: clearSecondEggDate ? null : (secondEggDate ?? this.secondEggDate),
      firstEggHatchDate: clearFirstEggHatchDate ? null : (firstEggHatchDate ?? this.firstEggHatchDate),
      secondEggHatchDate: clearSecondEggHatchDate ? null : (secondEggHatchDate ?? this.secondEggHatchDate),
      firstEggFosterId: clearFirstEggFosterId ? null : (firstEggFosterId ?? this.firstEggFosterId),
      secondEggFosterId: clearSecondEggFosterId ? null : (secondEggFosterId ?? this.secondEggFosterId),
      healthObservations: clearHealthObservations ? null : (healthObservations ?? this.healthObservations),
      behaviorNotes: clearBehaviorNotes ? null : (behaviorNotes ?? this.behaviorNotes),
      compatibilityNotes: clearCompatibilityNotes ? null : (compatibilityNotes ?? this.compatibilityNotes),
      notes: clearNotes ? null : (notes ?? this.notes),
      youngstersCount: youngstersCount ?? this.youngstersCount,
      cockBird: cockBird ?? this.cockBird,
      henBird: henBird ?? this.henBird,
      firstEggFoster: clearFirstEggFoster ? null : (firstEggFoster ?? this.firstEggFoster),
      secondEggFoster: clearSecondEggFoster ? null : (secondEggFoster ?? this.secondEggFoster),
      youngster1: youngster1 ?? this.youngster1,
      youngster2: youngster2 ?? this.youngster2,
    );
  }

  factory Breeding.fromJson(Map<String, dynamic> json) {
    return Breeding(
      id: int.tryParse(json['id']?.toString() ?? '') ?? 0,
      breedingSeason: int.tryParse(json['breeding_season']?.toString() ?? '') ??
          int.tryParse(json['season']?.toString() ?? '') ??
          int.tryParse(json['year']?.toString() ?? '') ??
          DateTime.now().year,
      boxNumber: json['box_number']?.toString() ?? json['box_no']?.toString() ?? '',
      cockBirdId: int.tryParse(json['cock_bird_id']?.toString() ?? '') ?? 0,
      henBirdId: int.tryParse(json['hen_bird_id']?.toString() ?? '') ?? 0,
      pairStatus: json['pair_status']?.toString() ?? json['status']?.toString() ?? '',
      matingDate: json['mating_date']?.toString() ?? json['pair_date']?.toString(),
      firstEggDate: json['first_egg_date']?.toString(),
      secondEggDate: json['second_egg_date']?.toString(),
      firstEggHatchDate: json['first_egg_hatch_date']?.toString() ?? json['first_egg_hatch']?.toString(),
      secondEggHatchDate: json['second_egg_hatch_date']?.toString() ?? json['second_egg_hatch']?.toString(),
      firstEggFosterId: int.tryParse(json['first_egg_foster_id']?.toString() ?? ''),
      secondEggFosterId: int.tryParse(json['second_egg_foster_id']?.toString() ?? ''),
      healthObservations: json['health_observations'] is String ? json['health_observations'] as String : null,
      behaviorNotes: json['behavior_notes'] is String ? json['behavior_notes'] as String : null,
      compatibilityNotes: json['compatibility_notes'] is String ? json['compatibility_notes'] as String : null,
      notes: json['notes'] is String ? json['notes'] as String : null,
      youngstersCount: int.tryParse(json['youngsters_count']?.toString() ?? '') ??
          ((json['youngster1'] != null || json['youngster1_id'] != null ? 1 : 0) +
              (json['youngster2'] != null || json['youngster2_id'] != null ? 1 : 0)),
      cockBird: json['cock_bird'] != null ? Bird.fromJson(json['cock_bird']) : null,
      henBird: json['hen_bird'] != null ? Bird.fromJson(json['hen_bird']) : null,
      firstEggFoster: json['first_egg_foster'] != null ? Bird.fromJson(json['first_egg_foster']) : null,
      secondEggFoster: json['second_egg_foster'] != null ? Bird.fromJson(json['second_egg_foster']) : null,
      youngster1: json['youngster1'] != null ? Bird.fromJson(json['youngster1']) : null,
      youngster2: json['youngster2'] != null ? Bird.fromJson(json['youngster2']) : null,
    );
  }
}
