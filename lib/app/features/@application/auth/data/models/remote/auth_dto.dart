import 'package:bird_matching_app/app/features/@application/login/presentation/login/models/login_response_dto.dart';

import 'auth_token_dto.dart';

class AuthDto {
  final LoginResponseDto user;
  final AuthTokenDto tokens;

  AuthDto({
    required this.user,
    required this.tokens,
  });

  factory AuthDto.fromJson(
    Map<String, dynamic> json,
  ) =>
      AuthDto(
        user: LoginResponseDto.fromJson(
          json['user'],
        ),
        tokens: AuthTokenDto(
          accessToken: json['accessToken'],
        ),
      );
}
