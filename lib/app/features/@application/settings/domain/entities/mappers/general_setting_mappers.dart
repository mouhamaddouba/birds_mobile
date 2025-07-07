import '../../../data/models/remote/response/settings_general_response_dto.dart';
import '../general_setting.dart';

extension GeneralSettingResponseDtoExtensions on SettingsGeneralResponseDto {
  GeneralSetting get toDomain => GeneralSetting(
        contactUsEmail: contactUsEmail,
        contactUsTechEmail: contactUsTechEmail,
        contactUsPhoneNumber: contactUsPhoneNumber,
        about: about,
        privacyPolicy: privacyPolicy,
      );
}
