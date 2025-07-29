import 'package:bird_matching_app/app/features/@application/birds/birds/models/bird.dart';

class ParentModel {
  final List<Bird> cocks;
  final List<Bird> hens;

  ParentModel({
    required this.cocks,
    required this.hens,
  });

  ParentModel.defaultObj()
      : this(
          cocks: [],
          hens: [],
        );

  ParentModel copyWith({
    List<Bird>? cocks,
    List<Bird>? hens,
  }) =>
      ParentModel(
        cocks: cocks ?? this.cocks,
        hens: hens ?? this.hens,
      );

  factory ParentModel.fromJson(Map<String, dynamic> json) {
    return ParentModel(
      cocks: (json['cocks'] as List<dynamic>?)?.map((e) => Bird.fromJson(e as Map<String, dynamic>)).toList() ?? [],
      hens: (json['hens'] as List<dynamic>?)?.map((e) => Bird.fromJson(e as Map<String, dynamic>)).toList() ?? [],
    );
  }


}


