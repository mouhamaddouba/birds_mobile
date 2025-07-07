class GeneralSetting {
  final String contactUsEmail;
  final String contactUsTechEmail;
  final String contactUsPhoneNumber;
  final String about;
  final String privacyPolicy;

  GeneralSetting({
    required this.contactUsEmail,
    required this.contactUsTechEmail,
    required this.contactUsPhoneNumber,
    required this.about,
    required this.privacyPolicy,
  });

  factory GeneralSetting.defaultObj() => GeneralSetting(
        contactUsEmail: '',
        contactUsTechEmail: '',
        contactUsPhoneNumber: '',
        about: '',
        privacyPolicy: '',
      );

  factory GeneralSetting.fromJson(
    Map<String, dynamic> json,
  ) =>
      GeneralSetting(
        contactUsEmail: json['consultationEmail'] ?? '',
        contactUsTechEmail: json['techEmail'] ?? '',
        contactUsPhoneNumber: json['techPhone'] ?? '',
        about: json['about'] ?? '',
        privacyPolicy: json['privacyPolicy'] ?? '',
      );

  Map<String, dynamic> toJson() => {
        'consultationEmail': contactUsEmail,
        'techEmail': contactUsTechEmail,
        'techPhone': contactUsPhoneNumber,
        'about': about,
        'privacyPolicy': privacyPolicy,
      };
}
