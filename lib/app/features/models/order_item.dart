import 'product.dart';

class OrderItem {
  final int id;
  final int transferOrderId;
  final int productId;
  final int quantity;
  final int? rejected;
  final String createdAt;
  final String updatedAt;
  final Product? product;

  OrderItem({
    required this.id,
    required this.transferOrderId,
    required this.productId,
    required this.quantity,
    this.rejected,
    required this.createdAt,
    required this.updatedAt,
    this.product,
  });

  factory OrderItem.fromJson(Map<String, dynamic> json) {
    return OrderItem(
      id: json['id'],
      transferOrderId: json['transfer_order_id'],
      productId: json['product_id'],
      quantity: json['quantity'],
      rejected: json['rejected'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      product: json['product'] != null ? Product.fromJson(json['product']) : null,
    );
  }

  Map<String, dynamic> toJson() => {
    'id': id,
    'transfer_order_id': transferOrderId,
    'product_id': productId,
    'quantity': quantity,
    'rejected': rejected,
    'created_at': createdAt,
    'updated_at': updatedAt,
    'product': product?.toJson(),
  };
}