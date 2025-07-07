class AuthTokensData {
  final String token;

  AuthTokensData({
    required this.token,
  });

  factory AuthTokensData.fromJson(
    Map<String, dynamic> json,
  ) =>
      AuthTokensData(
        token: json['token'],
      );

  Map<String, dynamic> toJson() => <String, dynamic>{
        'token': token,
      };

  AuthTokensData copyWith({
    String? token,
    String? refreshToken,
  }) =>
      AuthTokensData(
        token: token ?? this.token,
      );
}
