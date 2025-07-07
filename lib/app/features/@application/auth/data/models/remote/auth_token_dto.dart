class AuthTokenDto {
  final String accessToken;

  AuthTokenDto({
    required this.accessToken,
  });

  factory AuthTokenDto.fromJson(
    Map<String, dynamic> json,
  ) =>
      AuthTokenDto(
        accessToken: json['accessToken'],
      );
}
