class LoginResponseDto {
  final int id;
  final String name;
  final String email;
  final String role;

  LoginResponseDto({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
  });

  factory LoginResponseDto.fromJson(
    Map<String, dynamic> json,
  ) =>
      LoginResponseDto(
        id: json['id'],
        name: json['name'],
        email: json['email'],
        role: json['role'] ?? '',
      );
}
