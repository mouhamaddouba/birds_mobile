import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:bird_matching_app/app/core/extensions/ref_extensions.dart';
import 'package:bird_matching_app/app/features/models/cart_item.dart';

import '../../../../core/network/api_caller_provider.dart';
import '../../../../core/network_response/network_response.dart';
import '../../../../core/storage/app_storage.dart';
import '../../../../core/storage/app_storage_provider.dart';
import '../../../../core/values/constants/app_urls.dart';
import '../../../../global_widgets/app_default_dialog_widget.dart';
import '../../auth/providers/auth_service_provider.dart';
import '../presentation/cart/providers/cart_items_count_provider.dart';

class CartsService {
  final Ref ref;

  CartsService({
    required this.ref,
  });

  Future<void> save({
    required int itemsCount,
  }) async {
    final appStorage = ref.read(
      appStorageProvider,
    );
    await appStorage.write(
      key: AppStorageKeys.cartItemsCount,
      value: itemsCount,
    );

    final cartItemsCount = ref.read(
      cartItemsCountProvider.notifier,
    );
    cartItemsCount.state = itemsCount;
  }

  int? get cartItemsCount {
    final appStorage = ref.read(
      appStorageProvider,
    );
    return appStorage.read<int?>(
      key: AppStorageKeys.cartItemsCount,
      defaultValue: null,
    );
  }

  void getAll({
    required void Function(
      List<CartItem> cartItems,
    ) onSuccess,
    required Future<void> Function(
      String message,
      DialogTypeEnum dialogTypeEnum,
    ) onFailure,
  }) async {
    final apiCaller = ref.read(
      apiCallerProvider,
    );
    await apiCaller.post(
      url: AppUrls.cartGetAll,
      token: await ref
          .read(
            authServiceProvider,
          )
          .token,
      data: {},
      onSuccess: (
        dynamic data,
      ) async {
        final networkResponse = NetworkResponse.fromJson<CartItem>(
          data,
          CartItem.fromJson,
        );

        if (!networkResponse.isSuccess) {
          onFailure(
            networkResponse.message,
            DialogTypeEnum.error,
          );

          return;
        }

        onSuccess(
          networkResponse.dataList!,
        );
      },
      onError: (
        key,
        errorMessage,
      ) async {
        onFailure(
          errorMessage,
          DialogTypeEnum.error,
        );
      },
    );
  }

  void upsert({
    required int? cartItemId,
    required int? productId,
    required int quantity,
    required void Function(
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
      url: AppUrls.cartUpsert,
      token: await ref
          .read(
            authServiceProvider,
          )
          .token,
      data: {
        "cartItemId": cartItemId,
        "productId": productId,
        "quantity": quantity,
      },
      onSuccess: (
        dynamic data,
      ) async {
        ref.hideLoading();

        final networkResponse = NetworkResponse.fromJson(
          data,
          null,
        );

        if (!networkResponse.isSuccess) {
          onFailure(
            networkResponse.message,
            DialogTypeEnum.error,
          );

          return;
        }

        save(
          itemsCount: data['data']['quantity'],
        );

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

  void delete({
    required int cartItemId,
    required void Function(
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
    await apiCaller.delete(
      url: AppUrls.cartDelete(
        cartItemId,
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
        ref.hideLoading();

        final networkResponse = NetworkResponse.fromJson(
          data,
          null,
        );

        if (!networkResponse.isSuccess) {
          onFailure(
            networkResponse.message,
            DialogTypeEnum.error,
          );

          return;
        }

        save(
          itemsCount: 0,
        );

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
}
