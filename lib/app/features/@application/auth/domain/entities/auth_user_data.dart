class AuthUserData {
  final int id;
  final String name;
  final String email;
  final String role;

  AuthUserData({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
  });

  factory AuthUserData.fromJson(
    Map<String, dynamic> json,
  ) =>
      AuthUserData(
        id: json['id'],
        name: json['name'],
        email: json['email'],
        role: json['role'] ?? '',
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'email': email,
        'role': role,
      };

  AuthUserData copyWith({
    int? id,
    String? name,
    String? email,
    String? role,
    String? image,
    bool clearImage = false,
  }) =>
      AuthUserData(
        id: id ?? this.id,
        name: name ?? this.name,
        email: email ?? this.email,
        role: role ?? this.role,
      );
}
