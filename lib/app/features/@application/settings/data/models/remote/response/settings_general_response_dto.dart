class SettingsGeneralResponseDto {
  final String contactUsEmail;
  final String contactUsTechEmail;
  final String contactUsPhoneNumber;
  final String about;
  final String privacyPolicy;

  SettingsGeneralResponseDto({
    required this.contactUsEmail,
    required this.contactUsTechEmail,
    required this.contactUsPhoneNumber,
    required this.about,
    required this.privacyPolicy,
  });

  factory SettingsGeneralResponseDto.fromJson(
    Map<String, dynamic> json,
  ) =>
      SettingsGeneralResponseDto(
        contactUsEmail: json['consultationEmail'] ?? '',
        contactUsTechEmail: json['techEmail'] ?? '',
        contactUsPhoneNumber: json['techPhone'] ?? '',
        about: json['about'] ?? '',
        privacyPolicy: json['privacyPolicy'] ?? '',
      );
}
