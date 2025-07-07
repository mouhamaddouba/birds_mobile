import 'dart:io';

import '../../../../../models/order.dart';
import '../../../../../models/product.dart';
import '../../../../../models/transfer_order..dart';

class ProductUpsertUiState {
  final bool isLoading;
  final Product product;
  final Order? order;
  final TransferOrder? transferOrder;
  final List<File> imagesToUpload;

  ProductUpsertUiState({
    required this.isLoading,
    required this.product,
    required this.order,
    required this.transferOrder,
    required this.imagesToUpload,
  });

  ProductUpsertUiState.defaultObj()
      : this(
          isLoading: true,
          product: Product.defaultObject(),
          order: null,
          transferOrder: null,
          imagesToUpload: [],
        );

  ProductUpsertUiState copyWith({
    bool? isLoading,
    Product? product,
    Order? order,
    TransferOrder? transferOrder,
    List<File>? imagesToUpload,
  }) =>
      ProductUpsertUiState(
        isLoading: isLoading ?? this.isLoading,
        product: product ?? this.product,
        order: order ?? this.order,
        transferOrder: transferOrder ?? this.transferOrder,
        imagesToUpload: imagesToUpload ?? this.imagesToUpload,
      );
}
