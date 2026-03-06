import 'package:birds_mobile/app/core/network/api_caller_provider.dart';
import 'package:birds_mobile/app/core/network_response/network_response.dart';
import 'package:birds_mobile/app/core/values/constants/app_urls.dart';
import 'package:birds_mobile/app/features/@application/auth/providers/auth_service_provider.dart';
import 'package:birds_mobile/app/global_widgets/app_default_dialog_widget.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../../domain/models/pedigree_data_response.dart';
import 'ui/pedigree_details_ui_state.dart';

class PedigreeDetailsController extends AutoDisposeFamilyNotifier<PedigreeDetailsUiState, int> {
  @override
  PedigreeDetailsUiState build(
    int arg,
  ) {
    return PedigreeDetailsUiState.defaultObj();
  }

  Future<void> afterViewReady({
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    await fetchPedigree(onFailure: onFailure);
  }

  Future<void> fetchPedigree({
    int? generations,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    state = state.copyWith(
      isLoading: true,
      generations: generations ?? state.generations,
    );

    final apiCaller = ref.read(
      apiCallerProvider,
    );
    final url = AppUrls.pedigreeGetTree(
      arg,
      state.generations,
    );

    await apiCaller.get(
      url: url,
      token: await ref
          .read(
            authServiceProvider,
          )
          .token,
      onSuccess: (dynamic data) async {
        final networkResponse = NetworkResponse.fromJson<PedigreeDataResponse>(
          data,
          PedigreeDataResponse.fromJson,
        );

        if (!networkResponse.isSuccess) {
          state = state.copyWith(isLoading: false);
          onFailure(networkResponse.message, DialogTypeEnum.error);
          return;
        }

        state = state.copyWith(
          isLoading: false,
          pedigreeData: networkResponse.data,
        );
      },
      onError: (key, errorMessage) async {
        state = state.copyWith(isLoading: false);
        onFailure(errorMessage, DialogTypeEnum.error);
      },
    );
  }

  void updateGenerations(
    int gens, {
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) {
    fetchPedigree(
      generations: gens,
      onFailure: onFailure,
    );
  }
}
