import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/global_widgets/app_default_dialog_widget.dart';

import '../../../../../core/network/api_caller_provider.dart';
import '../../../../../core/network_response/network_response.dart';
import '../../../../../core/values/constants/app_urls.dart';
import '../../../../models/product.dart';
import '../../../auth/providers/auth_service_provider.dart';
import 'ui/products_ui_state.dart';
import 'view_models/product_view_model.dart';

class ProductsController extends AutoDisposeNotifier<ProductsUiState> {
  @override
  ProductsUiState build() {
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

  ProductsUiState _onInit() => ProductsUiState.defaultObj();

  void _onDispose() {}

  void _onResume() {}

  void _onCancel() {}

  ///endregion Lifecycle

  ///region Events

  void afterViewReady({
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    getAll(
      onFailure: onFailure,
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

    final apiCaller = ref.read(
      apiCallerProvider,
    );
    await apiCaller.post(
      url: AppUrls.productsGetAll(
        state.search,
        state.repoId,
        state.typeId,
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
        final networkResponse = NetworkResponse.fromJson<Product>(
          data,
          Product.fromJson,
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
                (element) => ProductViewModel(
                  product: element,
                  quantity: 1,
                  currentQuantity: 1,
                  cartItem: null,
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

        onFailure(
          errorMessage,
          DialogTypeEnum.error,
        );
      },
    );
  }

  Future<void> updateQuantity({
    required int value,
    required int index,
  }) async {
    final viewModels = state.viewModels;

    final currentQuantity = viewModels[index].currentQuantity;
    final updatedQuantity = currentQuantity + value;

    var item = viewModels[index];
    item = item.copyWith(
      currentQuantity: updatedQuantity,
    );
    viewModels[index] = item;

    state = state.copyWith(
      viewModels: [
        ...viewModels,
      ],
    );
  }

  void updateState({
    required ProductsUiState newState,
  }) {
    state = newState;
  }

  ///endregion Events

  ///region Private functions

  ///endregion Private functions
}
