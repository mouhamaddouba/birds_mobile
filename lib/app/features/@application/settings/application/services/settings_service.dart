import 'dart:convert';

import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/data/data_state.dart';
import 'package:bird_matching_app/app/core/error/failures.dart';
import 'package:bird_matching_app/app/core/storage/app_storage.dart';
import 'package:bird_matching_app/app/core/storage/app_storage_provider.dart';

import '../../domain/entities/general_setting.dart';
import '../../domain/use_cases/settings_general_use_case.dart';
import '../../providers/settings_general_use_case_provider.dart';

class SettingsService {
  final Ref ref;

  SettingsService({
    required this.ref,
  });

  Future<void> prepareGeneral({
    required Future<void> Function() onSuccess,
    required Future<void> Function(
      Failure failure,
    ) onFailure,
  }) async {
    final useCase = ref.read(
      settingsGeneralUseCaseProvider,
    );

    final result = await useCase.call(
      Params(),
    );

    await result.fold(
      (Failure failure) {
        onFailure(
          failure,
        );
      },
      (DataState<GeneralSetting> dataState) async {
        final generalSetting = dataState.data;

        await save(
          generalSetting,
        );
      },
    );
  }

  Future<void> save(
    GeneralSetting generalSetting,
  ) async {
    final appStorage = ref.read(
      appStorageProvider,
    );

    final jsonData = generalSetting.toJson();

    final jsonString = jsonEncode(
      jsonData,
    );

    await appStorage.write<String>(
      key: AppStorageKeys.settingsGeneral,
      value: jsonString,
    );
  }

  GeneralSetting get general {
    final appStorage = ref.read(
      appStorageProvider,
    );

    final jsonString = appStorage.read<String?>(
      key: AppStorageKeys.settingsGeneral,
      defaultValue: null,
    );

    if (jsonString == null) {
      return GeneralSetting.defaultObj();
    }

    final jsonData = jsonDecode(
      jsonString,
    );

    return GeneralSetting.fromJson(
      jsonData,
    );
  }
}
