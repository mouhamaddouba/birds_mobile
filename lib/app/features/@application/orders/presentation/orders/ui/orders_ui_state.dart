import 'package:bird_matching_app/app/features/models/order.dart';

class OrdersUiState {
  final bool isLoading;
  final List<Order> orders;
  final bool isEmployee;

  OrdersUiState({
    required this.isLoading,
    required this.orders,
    required this.isEmployee,
  });

  OrdersUiState.defaultObj()
      : this(
          isLoading: true,
          orders: [],
          isEmployee: false,
        );

  OrdersUiState copyWith({
    bool? isLoading,
    List<Order>? orders,
    bool? isEmployee,
  }) =>
      OrdersUiState(
        isLoading: isLoading ?? this.isLoading,
        orders: orders ?? this.orders,
        isEmployee: isEmployee ?? this.isEmployee,
      );
}
