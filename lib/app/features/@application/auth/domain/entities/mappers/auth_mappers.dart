import '../../../data/models/remote/auth_dto.dart';
import '../auth_data.dart';
import '../auth_tokens_data.dart';
import '../auth_user_data.dart';

extension AuthDtoExtensions on AuthDto {
  AuthData get toDomain => AuthData(
        user: AuthUserData(
          id: user.id,
          name: user.name,
          email: user.email,
          role: user.role,
        ),
        tokens: AuthTokensData(
          token: tokens.accessToken,
        ),
      );
}
