import 'pedigree_node.dart';

class PedigreeDataResponse {
  final PedigreeNode data;
  final PedigreeBird bird;

  PedigreeDataResponse({
    required this.data,
    required this.bird,
  });

  factory PedigreeDataResponse.fromJson(Map<String, dynamic> json) {
    // The API might return the bird object directly in 'data' field,
    // or it might return a nested structure with 'data' and 'bird' keys.
    if (json.containsKey('data') && json.containsKey('bird')) {
      return PedigreeDataResponse(
        data: PedigreeNode.fromJson(json['data'] as Map<String, dynamic>),
        bird: PedigreeBird.fromJson(json['bird'] as Map<String, dynamic>),
      );
    }

    // Fallback: Assume the json passed here is the bird object itself
    // (which is the case when NetworkResponse extracts 'data' from the API)
    return PedigreeDataResponse(
      data: PedigreeNode.fromJson(json),
      bird: PedigreeBird.fromJson(json),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'data': data.toJson(),
      'bird': bird.toJson(),
    };
  }
}

class PedigreeBird {
  final int id;
  final String ringNumber;
  final int hatchYear;

  PedigreeBird({
    required this.id,
    required this.ringNumber,
    required this.hatchYear,
  });

  factory PedigreeBird.fromJson(Map<String, dynamic> json) {
    return PedigreeBird(
      id: json['id'] ?? 0,
      ringNumber: json['ring_number'] ?? '',
      hatchYear: json['hatch_year'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'ring_number': ringNumber,
      'hatch_year': hatchYear,
    };
  }
}
