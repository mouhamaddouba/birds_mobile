import 'package:bird_matching_app/app/global_widgets/app_default_dialog_widget.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../../../../../core/network/api_caller_provider.dart';
import '../../../../../core/network_response/network_response.dart';
import '../../../../../core/values/constants/app_urls.dart';
import '../../../auth/providers/auth_service_provider.dart';
import '../../model/artical.dart';
import 'ui/article_details_ui_state.dart';

class ArticleDetailsController extends AutoDisposeNotifier<ArticleDetailsUiState> {
  @override
  ArticleDetailsUiState build() {
    ///region Lifecycle

    final state = _onInit();

    ref.onResume(
          () {
        _onResume();
      },
    );

    ref.onCancel(
          () {
        _onCancel();
      },
    );

    ref.onDispose(
          () {
        _onDispose();
      },
    );

    ///endregion Lifecycle

    return state;
  }

  ///region Lifecycle

  ArticleDetailsUiState _onInit() => ArticleDetailsUiState.defaultObj();

  void _onDispose() {}

  void _onResume() {}

  void _onCancel() {}

  ///endregion Lifecycle

  ///region Events

  void afterViewReady({
    required int id,
  }) {
    state = state.copyWith(
      id: id,
    );
  }

  Future<void> get({
    required Future<void> Function(
        String message,
        DialogTypeEnum dialogTypeEnum,
        ) onFailure,
  }) async {
    state = state.copyWith(
      isLoading: true,
    );

    final apiCaller = ref.read(
      apiCallerProvider,
    );
    await apiCaller.get(
      url: AppUrls.articlesGet(
        idOrSlug: state.id,
      ),
      token: await ref
          .read(
        authServiceProvider,
      )
          .token,
      data: {},
      onSuccess: (dynamic data,) async {
        final networkResponse = NetworkResponse.fromJson<Article>(
          data,
          Article.fromJson,
        );

        if (!networkResponse.isSuccess) {
          state = state.copyWith(
            isLoading: false,
          );

          onFailure(
            networkResponse.message,
            DialogTypeEnum.error,
          );

          return;
        }

        state = state.copyWith(
          isLoading: false,
          article: networkResponse.data,
        );
      },
      onError: (key,
          errorMessage,) async {
        state = state.copyWith(
          isLoading: false,
        );

        state = state.copyWith(
          isLoading: false,
        );

        onFailure(
          errorMessage,
          DialogTypeEnum.error,
        );
      },
    );
  }

///endregion Events

///region Private functions

///endregion Private functions
}
