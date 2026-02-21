import 'package:birds_mobile/app/features/@application/birds/birds/models/bird.dart';

class BestPair {
  final Bird? cockBird;
  final Bird? henBird;
  final int totalYoungsters;
  final int breedingCount;
  final String pairKey;

  BestPair({
    this.cockBird,
    this.henBird,
    required this.totalYoungsters,
    required this.breedingCount,
    required this.pairKey,
  });

  /// Convenience getters for display
  String get maleRingNumber => cockBird?.ringNumber ?? '-';
  String get femaleRingNumber => henBird?.ringNumber ?? '-';
  int get youngstersCount => totalYoungsters;
  int get bredTimes => breedingCount;

  factory BestPair.fromJson(Map<String, dynamic> json) {
    return BestPair(
      cockBird: json['cock_bird'] != null ? Bird.fromJson(json['cock_bird'] as Map<String, dynamic>) : null,
      henBird: json['hen_bird'] != null ? Bird.fromJson(json['hen_bird'] as Map<String, dynamic>) : null,
      totalYoungsters: int.tryParse(json['total_youngsters']?.toString() ?? '') ?? 0,
      breedingCount: int.tryParse(json['breeding_count']?.toString() ?? '') ?? 0,
      pairKey: json['pair_key']?.toString() ?? '',
    );
  }
}
