class AuthUserDto {
  final int id;
  final String name;
  final String email;
  final String role;
  final String? image;

  AuthUserDto({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    required this.image,
  });

  factory AuthUserDto.fromJson(
    Map<String, dynamic> json,
  ) =>
      AuthUserDto(
        id: json['id'],
        name: json['name'],
        email: json['email'],
        role: json['role'] ?? json['admin'] ?? '',
        image: json['image'],
      );
}
