import 'dart:async';

import 'package:birds_mobile/app/core/network/api_caller_provider.dart';
import 'package:birds_mobile/app/core/network_response/network_response.dart';
import 'package:birds_mobile/app/core/values/constants/app_urls.dart';
import 'package:birds_mobile/app/features/@application/auth/providers/auth_service_provider.dart';
import 'package:birds_mobile/app/features/@application/birds/birds/models/bird.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import 'ui/spotlight_ui_state.dart';

/// Quick find: searches birds by ring number as you type (debounced),
/// across normal and foster birds.
class SpotlightController extends AutoDisposeNotifier<SpotlightUiState> {
  static const _debounce = Duration(milliseconds: 260);

  Timer? _timer;
  var _requestId = 0;

  @override
  SpotlightUiState build() {
    ref.onDispose(
      () {
        _timer?.cancel();
      },
    );

    return SpotlightUiState.defaultObj();
  }

  ///region Events

  void onQueryChanged({
    required String value,
  }) {
    final query = value.trim();
    state = state.copyWith(
      query: query,
      isLoading: query.isNotEmpty,
      results: query.isEmpty ? [] : state.results,
    );

    _timer?.cancel();
    if (query.isEmpty) {
      return;
    }

    _timer = Timer(
      _debounce,
      () => _search(
        query: query,
      ),
    );
  }

  ///endregion Events

  Future<void> _search({
    required String query,
  }) async {
    final requestId = ++_requestId;
    final apiCaller = ref.read(
      apiCallerProvider,
    );
    final token = await ref
        .read(
          authServiceProvider,
        )
        .token;

    final found = <Bird>[];

    // Normal birds first, then fosters (the API filters by `foster`).
    for (final foster in [0, 1]) {
      await apiCaller.get(
        url: AppUrls.birdsGetAll(
          null,
          query,
          null,
          null,
          null,
          null,
          foster,
        ),
        token: token,
        onSuccess: (
          dynamic data,
        ) async {
          final networkResponse = NetworkResponse.fromJson<Bird>(
            data,
            Bird.fromJson,
          );
          if (networkResponse.isSuccess) {
            found.addAll(
              networkResponse.dataList,
            );
          }
        },
        onError: (
          key,
          errorMessage,
        ) async {},
      );
    }

    // A newer query started meanwhile: drop this result.
    if (requestId != _requestId) {
      return;
    }

    state = state.copyWith(
      isLoading: false,
      results: found.take(20).toList(),
    );
  }
}
