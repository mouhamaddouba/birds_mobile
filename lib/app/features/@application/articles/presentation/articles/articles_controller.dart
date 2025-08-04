import 'package:bird_matching_app/app/features/@application/articles/model/artical.dart';
import 'package:bird_matching_app/app/features/@application/articles/presentation/articles/view_models/category_view_model.dart';
import 'package:bird_matching_app/app/global_widgets/app_default_dialog_widget.dart';
import 'package:collection/collection.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../../../../core/network/api_caller_provider.dart';
import '../../../../../core/network_response/network_response.dart';
import '../../../../../core/values/constants/app_urls.dart';
import '../../../auth/providers/auth_service_provider.dart';
import '../../model/category.dart';
import 'ui/articles_ui_state.dart';
import 'view_models/article_view_model.dart';

class ArticlesController extends AutoDisposeNotifier<ArticlesUiState> {
  @override
  ArticlesUiState build() {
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

  ArticlesUiState _onInit() => ArticlesUiState.defaultObj();

  void _onDispose() {}

  void _onResume() {}

  void _onCancel() {}

  ///endregion Lifecycle

  ///region Events

  Future<void> categoriesGetAll({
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
      url: AppUrls.categoriesGetAll(),
      token: await ref
          .read(
            authServiceProvider,
          )
          .token,
      data: {},
      onSuccess: (
        dynamic data,
      ) async {
        final networkResponse = NetworkResponse.fromJson<Category>(
          data,
          Category.fromJson,
        );

        List<CategoryViewModel>? newViewModel = [];

        newViewModel = networkResponse.dataList
            ?.mapIndexed(
              (index, element) => CategoryViewModel(
                data: element,
                isSelected: false,
              ),
            )
            .toList();

        newViewModel?.insert(
          0,
          CategoryViewModel(
            data: Category(
              id: 0,
              name: {
                'ar': 'الكل',
                'en': 'All',
              },
              slug: '',
              description: {},
              articlesCount: '',
              publishedArticlesCount: '',
              createdAt: '',
              updatedAt: '',
            ),
            isSelected: true,
          ),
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
          categoriesViewModels: newViewModel,
          categorySelect: state.categoriesViewModels
              ?.firstWhereOrNull(
                (element) => element.isSelected == true,
              )
              ?.data,
        );

        getAll(
          onFailure: onFailure,
        );
      },
      onError: (
        key,
        errorMessage,
      ) async {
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

  Future<void> getAll({
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    state = state.copyWith(
      isLoading: true,
    );

    final categoryId = state.categorySelect.id == 0 ? null : state.categorySelect.id;

    final apiCaller = ref.read(
      apiCallerProvider,
    );
    await apiCaller.get(
      url: AppUrls.articlesGetAll(
        perPage: 1,
        categoryId: categoryId,
      ),
      token: await ref
          .read(
            authServiceProvider,
          )
          .token,
      data: {},
      onSuccess: (
        dynamic data,
      ) async {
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
          viewModels: networkResponse.dataList!
              .map(
                (element) => ArticleViewModel(
                  data: element,
                ),
              )
              .toList(),
        );
      },
      onError: (
        key,
        errorMessage,
      ) async {
        state = state.copyWith(
          isLoading: false,
        );

        state = state.copyWith(
          isLoading: false,
          // viewModels: [
          //   ArticleViewModel(
          //     data: Article(
          //       id: 4,
          //       title: {'ar': "نصائح للعناية بالطيور", 'en': "Tips for Bird Care"},
          //       slug: "tips-for-bird-care",
          //       content: {
          //         'ar':
          //             "تعرف على أهم النصائح للعناية بالطيور في منزلك  تعرف على أهم النصائح للعناية بالطيور في منزلك  تعرف على أهم النصائح للعناية بالطيور في منزلك  تعرف على أهم النصائح للعناية بالطيور في منزلك",
          //         'en':
          //             "Learn the most important tips for taking care of birds at home Learn the most important tips for taking care of birds at home Learn the most important tips for taking care of birds at home Learn the most important tips for taking care of birds at home"
          //       },
          //       excerpt: {
          //         'ar': "تعرف على أهم النصائح للعناية بالطيور في منزلك",
          //         'en': "Learn the most important tips for taking care of birds at home"
          //       },
          //       imageUrl: "https://example.com/bird-care.jpg",
          //       isPublished: true,
          //       category: Category(
          //         id: 1,
          //         name: {'ar': "الرعاية", 'en': "Care"},
          //         slug: "care",
          //         createdAt: '',
          //         description: {'ar': "وصف", 'en': "description"},
          //         articlesCount: '',
          //         publishedArticlesCount: '',
          //         updatedAt: '',
          //       ),
          //       author: Author(
          //         id: 1,
          //         name: "أحمد محمد",
          //       ),
          //       createdAt: "2025-06-22T10:30:00.000000Z",
          //       updatedAt: "2025-06-22T10:30:00.000000Z",
          //     ),
          //   ),
          // ],
        );

        onFailure(
          errorMessage,
          DialogTypeEnum.error,
        );
      },
    );
  }

  void getPage({
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) {
    if (state.isPaging || state.paging.nextPage == -1 || state.isLoading) {
      return;
    }

    state = state.copyWith(
      paging: state.paging.copyWith(
        pageNumber: state.paging.nextPage,
      ),
      isPaging: true,
    );

    getAll(
      onFailure: onFailure,
    );
  }

  void refresh({
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) {
    state = state.copyWith(
      paging: state.paging.copyWith(
        pageNumber: 1,
        nextPage: -1,
      ),
      isPaging: false,
    );

    getAll(
      onFailure: onFailure,
    );
  }

  void onTypeTopicEnumTap({
    // required ArticlesTypeTopicEnum typeTopicEnum,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) {
    // if (typeTopicEnum == state.typeTopicEnum) {
    //   return;
    // }

    state = state.copyWith(
      // typeTopicEnum: typeTopicEnum,
      paging: state.paging.copyWith(
        pageNumber: 1,
        nextPage: -1,
      ),
      isPaging: false,
    );

    getAll(
      onFailure: onFailure,
    );
  }

  void search({
    required String searchText,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) {
    state = state.copyWith(
      search: searchText,
      paging: state.paging.copyWith(
        pageNumber: 1,
        nextPage: -1,
      ),
      isPaging: false,
    );

    getAll(
      onFailure: onFailure,
    );
  }

  Future<void> select({
    required int index,
    required CategoryViewModel? viewModel,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    final viewModels = [
      ...?state.categoriesViewModels,
    ];

    var currentViewModel = viewModels[index];

    if (currentViewModel.isSelected) {
      viewModels[index] = currentViewModel.copyWith(
        isSelected: false,
      );
    } else {
      final indexOfOldSelectedItem = viewModels.indexWhere(
        (element) => element.isSelected,
      );

      if (indexOfOldSelectedItem != -1) {
        viewModels[indexOfOldSelectedItem] = viewModels[indexOfOldSelectedItem].copyWith(
          isSelected: false,
        );
      }

      viewModels[index] = currentViewModel.copyWith(
        isSelected: true,
      );
    }

    state = state.copyWith(
      categoriesViewModels: [
        ...viewModels,
      ],
      categorySelect: viewModel?.data,
      viewModels: [],
    );
    getAll(
      onFailure: onFailure,
    );
  }

  ///endregion Events

  ///region Private functions

  ///endregion Private functions
}
