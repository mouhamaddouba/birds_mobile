import 'package:bird_matching_app/app/features/models/order.dart';
import 'package:bird_matching_app/app/features/models/product.dart';
import 'package:bird_matching_app/app/features/models/transfer_order..dart';

import '../../../../../models/order_item.dart';

class ProductDetailsUiState {
  final bool isLoading;
  final int productId;
  final Product product;
  final Order? order;
  final OrderItem? orderItem;
  final TransferOrder? transferOrder;
  final int quantity;
  final int selectedImageIndex;
  final bool isEmployee;

  ProductDetailsUiState({
    required this.isLoading,
    required this.productId,
    required this.product,
    required this.order,
    required this.orderItem,
    required this.transferOrder,
    required this.quantity,
    required this.selectedImageIndex,
    required this.isEmployee,
  });

  ProductDetailsUiState.defaultObj()
      : this(
          isLoading: true,
          productId: -1,
          product: Product.defaultObject(),
          order: null,
          orderItem: null,
          transferOrder: null,
          quantity: 1,
          selectedImageIndex: 0,
          isEmployee: false,
        );

  ProductDetailsUiState copyWith({
    bool? isLoading,
    int? productId,
    Product? product,
    Order? order,
    OrderItem? orderItem,
    TransferOrder? transferOrder,
    int? quantity,
    int? selectedImageIndex,
    bool? isEmployee,
  }) =>
      ProductDetailsUiState(
        isLoading: isLoading ?? this.isLoading,
        productId: productId ?? this.productId,
        product: product ?? this.product,
        order: order ?? this.order,
        orderItem: orderItem ?? this.orderItem,
        transferOrder: transferOrder ?? this.transferOrder,
        quantity: quantity ?? this.quantity,
        selectedImageIndex: selectedImageIndex ?? this.selectedImageIndex,
        isEmployee: isEmployee ?? this.isEmployee,
      );
}
