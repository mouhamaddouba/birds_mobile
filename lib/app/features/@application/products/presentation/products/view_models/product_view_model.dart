import 'package:bird_matching_app/app/features/models/cart_item.dart';
import 'package:bird_matching_app/app/features/models/product.dart';

class ProductViewModel {
  final Product product;
  final int quantity;
  final int currentQuantity;
  final CartItem? cartItem;

  ProductViewModel({
    required this.product,
    required this.quantity,
    required this.currentQuantity,
    required this.cartItem,
  });

  ProductViewModel copyWith({
    Product? product,
    int? quantity,
    int? currentQuantity,
    CartItem? cartItem,
  }) =>
      ProductViewModel(
        product: product ?? this.product,
        quantity: quantity ?? this.quantity,
        currentQuantity: currentQuantity ?? this.currentQuantity,
        cartItem: cartItem ?? this.cartItem,
      );
}
