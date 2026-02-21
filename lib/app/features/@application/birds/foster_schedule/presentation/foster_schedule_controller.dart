import 'package:birds_mobile/app/core/network/api_caller_provider.dart';
import 'package:birds_mobile/app/core/network_response/network_response.dart';
import 'package:birds_mobile/app/core/values/constants/app_urls.dart';

import 'package:birds_mobile/app/features/@application/auth/providers/auth_service_provider.dart';
import 'package:birds_mobile/app/features/@application/birds/birds/models/bird.dart';
import 'package:birds_mobile/app/features/@application/birds/foster_schedule/data/models/foster_schedule_response.dart';
import 'package:birds_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'ui/foster_schedule_ui_state.dart';

class FosterScheduleController extends AutoDisposeNotifier<FosterScheduleUiState> {
  @override
  FosterScheduleUiState build() {
    return FosterScheduleUiState.defaultObj();
  }

  Future<void> afterViewReady({
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    await fetchFosterBirds(onFailure: onFailure);
  }

  Future<void> fetchFosterBirds({
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
    bool showLoading = true,
  }) async {
    if (showLoading) {
      state = state.copyWith(isLoading: true);
    }

    final apiCaller = ref.read(apiCallerProvider);

    await apiCaller.get(
      url: AppUrls.fosterScheduleGetAll(null),
      token: await ref.read(authServiceProvider).token,
      onSuccess: (dynamic data) {
        try {
          final fosterResponse = FosterScheduleResponse.fromJson(data as Map<String, dynamic>);

          if (!fosterResponse.isSuccess) {
            state = state.copyWith(isLoading: false);
            onFailure(fosterResponse.message, DialogTypeEnum.error);
            return;
          }

          state = state.copyWith(
            isLoading: false,
            fosterBirds: fosterResponse.data?.fosterSchedule ?? [],
          );
        } catch (e) {
          state = state.copyWith(isLoading: false);
          onFailure('Parse Error: $e', DialogTypeEnum.error);
        }
      },
      onError: (key, errorMessage) {
        state = state.copyWith(isLoading: false);
        onFailure(errorMessage, DialogTypeEnum.error);
      },
    );
  }

  Future<void> refresh({
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    await fetchFosterBirds(onFailure: onFailure, showLoading: false);
  }

  Future<void> releaseEgg({
    required int birdId,
    required Future<void> Function() onSuccess,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    state = state.copyWith(isReleasingEgg: true);

    final apiCaller = ref.read(apiCallerProvider);

    await apiCaller.post(
      url: AppUrls.fosterScheduleReleaseEgg(birdId),
      token: await ref.read(authServiceProvider).token,
      data: const <String, dynamic>{}, // Provide empty data
      onSuccess: (dynamic data) async {
        final networkResponse = NetworkResponse.fromJson(data, null);

        if (!networkResponse.isSuccess) {
          state = state.copyWith(isReleasingEgg: false);
          onFailure(networkResponse.message, DialogTypeEnum.error);
          return;
        }

        // Silent refresh to grab updated computed fields
        await fetchFosterBirds(onFailure: onFailure, showLoading: false);

        state = state.copyWith(isReleasingEgg: false);
        await onSuccess();
      },
      onError: (key, errorMessage) {
        state = state.copyWith(isReleasingEgg: false);
        onFailure(errorMessage, DialogTypeEnum.error);
      },
    );
  }

  Future<void> addEggDate({
    required Bird bird,
    required String eggDate,
    required Future<void> Function() onSuccess,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    state = state.copyWith(isAddingDate: true);

    final apiCaller = ref.read(apiCallerProvider);

    final request = <String, dynamic>{
      'egg_date': eggDate,
    };

    await apiCaller.post(
      url: AppUrls.fosterBirdAddEggDate(bird.id),
      token: await ref.read(authServiceProvider).token,
      data: request,
      onSuccess: (dynamic data) async {
        final networkResponse = NetworkResponse.fromJson(data, null);

        if (!networkResponse.isSuccess) {
          state = state.copyWith(isAddingDate: false);
          onFailure(networkResponse.message, DialogTypeEnum.error);
          return;
        }

        // Silent refresh to grab updated computed fields and egg dates
        await fetchFosterBirds(onFailure: onFailure, showLoading: false);

        state = state.copyWith(isAddingDate: false);
        await onSuccess();
      },
      onError: (key, errorMessage) {
        state = state.copyWith(isAddingDate: false);
        onFailure(errorMessage, DialogTypeEnum.error);
      },
    );
  }

  Future<void> removeEggDate({
    required Bird bird,
    required String eggDate,
    required Future<void> Function() onSuccess,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    state = state.copyWith(isRemovingDate: true);

    final apiCaller = ref.read(apiCallerProvider);

    final request = <String, dynamic>{
      'egg_date': eggDate,
    };

    await apiCaller.post(
      url: AppUrls.fosterBirdRemoveEggDate(bird.id),
      token: await ref.read(authServiceProvider).token,
      data: request,
      onSuccess: (dynamic data) async {
        final networkResponse = NetworkResponse.fromJson(data, null);

        if (!networkResponse.isSuccess) {
          state = state.copyWith(isRemovingDate: false);
          onFailure(networkResponse.message, DialogTypeEnum.error);
          return;
        }

        // Silent refresh to grab updated computed fields and egg dates
        await fetchFosterBirds(onFailure: onFailure, showLoading: false);

        state = state.copyWith(isRemovingDate: false);
        await onSuccess();
      },
      onError: (key, errorMessage) {
        state = state.copyWith(isRemovingDate: false);
        onFailure(errorMessage, DialogTypeEnum.error);
      },
    );
  }

  Future<void> updateEggDates({
    required Bird bird,
    required List<String> eggDates,
    required Future<void> Function() onSuccess,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    state = state.copyWith(isAddingDate: true);

    final apiCaller = ref.read(apiCallerProvider);

    final request = <String, dynamic>{
      'egg_dates': eggDates,
    };

    await apiCaller.put(
      url: AppUrls.fosterBirdEggDates(bird.id),
      token: await ref.read(authServiceProvider).token,
      data: request,
      onSuccess: (dynamic data) async {
        final networkResponse = NetworkResponse.fromJson(data, null);

        if (!networkResponse.isSuccess) {
          state = state.copyWith(isAddingDate: false);
          onFailure(networkResponse.message, DialogTypeEnum.error);
          return;
        }

        // Silent refresh to grab updated computed fields and egg dates
        await fetchFosterBirds(onFailure: onFailure, showLoading: false);

        state = state.copyWith(isAddingDate: false);
        await onSuccess();
      },
      onError: (key, errorMessage) {
        state = state.copyWith(isAddingDate: false);
        onFailure(errorMessage, DialogTypeEnum.error);
      },
    );
  }
}
