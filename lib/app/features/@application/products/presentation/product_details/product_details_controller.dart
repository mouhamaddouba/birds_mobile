import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/ref_extensions.dart';
import 'package:bird_matching_app/app/core/network/api_caller_provider.dart';
import 'package:bird_matching_app/app/features/@application/auth/providers/auth_service_provider.dart';
import 'package:bird_matching_app/app/features/models/product.dart';
import 'package:bird_matching_app/app/global_widgets/app_default_dialog_widget.dart';

import '../../../../../core/network_response/network_response.dart';
import '../../../../../core/values/constants/app_urls.dart';
import '../../../../models/order.dart';
import '../../../../models/order_item.dart';
import '../../../../models/transfer_order..dart' show TransferOrder;
import 'ui/product_details_ui_state.dart';

class ProductDetailsController extends AutoDisposeNotifier<ProductDetailsUiState> {
  @override
  ProductDetailsUiState build() {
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

  ProductDetailsUiState _onInit() => ProductDetailsUiState.defaultObj();

  void _onDispose() {}

  void _onResume() {}

  void _onCancel() {}

  ///endregion Lifecycle

  ///region Events

  void afterViewReady({
    required int productId,
    required Product? product,
    required Order? order,
    required OrderItem? orderItem,
    required TransferOrder? transferOrder,
    required int quantity,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    state = state.copyWith(
      productId: productId,
      product: product,
      order: order,
      orderItem: orderItem,
      transferOrder: transferOrder,
      quantity: quantity,
      // isLoading: product == null,
      isEmployee: await ref
          .read(
            authServiceProvider,
          )
          .isEmployee,
    );

    // if (product == null) {
    get(
      productId: productId,
      onFailure: onFailure,
    );
    // }
  }

  Future<void> get({
    required int productId,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    final apiCaller = ref.read(
      apiCallerProvider,
    );
    await apiCaller.post(
      url: AppUrls.productsGet(
        productId,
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
          product: networkResponse.data!,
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

  Future<void> makeAnAction({
    required int orderItemId,
    required bool isPrepare,
    required Future<void> Function(
      String message,
    ) onSuccess,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    ref.showLoading();

    final apiCaller = ref.read(
      apiCallerProvider,
    );
    await apiCaller.post(
      url: isPrepare
          ? AppUrls.ordersPrepare(
              orderItemId,
            )
          : AppUrls.ordersNonCompliant(
              orderItemId,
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
        final networkResponse = NetworkResponse.fromJson(
          data,
          null,
        );

        if (!networkResponse.isSuccess) {
          ref.hideLoading();

          onFailure(
            networkResponse.message,
            DialogTypeEnum.error,
          );

          return;
        }

        ref.hideLoading();

        onSuccess(
          networkResponse.message,
        );
      },
      onError: (
        key,
        errorMessage,
      ) async {
        ref.hideLoading();

        onFailure(
          errorMessage,
          DialogTypeEnum.error,
        );
      },
    );
  }

  void updateState({
    required ProductDetailsUiState newState,
  }) {
    state = newState;
  }

  void updateSelectedImageIndex({
    required int value,
  }) {
    final images = state.product.getImages();

    state = state.copyWith(
      selectedImageIndex: (state.selectedImageIndex + value) % images.length,
    );
  }

  ///endregion Events

  ///region Private functions

  ///endregion Private functions
}
