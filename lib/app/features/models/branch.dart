class Branch {
  final int id;
  final String name;
  final String createdAt;
  final String updatedAt;

  Branch({
    required this.id,
    required this.name,
    required this.createdAt,
    required this.updatedAt,
  });

  Branch.defaultObj()
      : this(
          id: 0,
          name: '',
          createdAt: '',
          updatedAt: '',
        );

  Branch copyWith({
    int? id,
    String? name,
    String? createdAt,
    String? updatedAt,
  }) =>
      Branch(
        id: id ?? this.id,
        name: name ?? this.name,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );

  factory Branch.fromJson(Map<String, dynamic> json) {
    return Branch(
      id: json['id'],
      name: json['name'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'created_at': createdAt,
        'updated_at': updatedAt,
      };
}
