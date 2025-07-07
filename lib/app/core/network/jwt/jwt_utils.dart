import 'package:dart_jsonwebtoken/dart_jsonwebtoken.dart';

abstract class JwtUtils {
  static DateTime extractExpirationDate({
    required String token,
  }) {
    try {
      final jwt = JWT.decode(
        token,
      );

      final exp = jwt.payload['exp'];

      if (exp == null) {
        throw Exception(
          'Token does not contain expiration claim',
        );
      }

      return DateTime.fromMillisecondsSinceEpoch(
        exp * 1000,
      ).toUtc();
    } catch (exception) {
      throw Exception(
        'Failed to extract expiration date: $exception',
      );
    }
  }

  static bool isTokenExpired({
    required String token,
  }) {
    try {
      final expirationDate = extractExpirationDate(
        token: token,
      );

      return DateTime.now().toUtc().isAfter(
            expirationDate,
          );
    } catch (exception) {
      return true;
    }
  }
}
