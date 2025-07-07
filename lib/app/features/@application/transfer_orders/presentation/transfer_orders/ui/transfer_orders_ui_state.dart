import 'package:bird_matching_app/app/features/models/transfer_order..dart';

import '../../../../orders/enums/order_status_enum.dart';

const newStep01FilterStatus = 'New01';
const newStep02FilterStatus = 'New02';
const newStep03FilterStatus = 'New03';

class TransferOrdersUiState {
  final bool isLoading;
  final List<TransferOrder> transferOrders;

  // OrderStatusEnum.pending.code 'employee'
  // !OrderStatusEnum.pending.code 'employee'
  // '' => 'manager' all transfer orders
  // 'New01' && New02' => 'manager' make new transfer order
  final String filterStatus;
  final bool isEmployee;

  final TransferOrder newTransferOrder;

  TransferOrdersUiState({
    required this.isLoading,
    required this.transferOrders,
    required this.filterStatus,
    required this.isEmployee,
    required this.newTransferOrder,
  });

  TransferOrdersUiState.defaultObj()
      : this(
          isLoading: true,
          transferOrders: [],
          filterStatus: OrderStatusEnum.pending.code,
          isEmployee: false,
          newTransferOrder: TransferOrder.defaultObj(),
        );

  TransferOrdersUiState copyWith({
    bool? isLoading,
    List<TransferOrder>? transferOrders,
    String? filterStatus,
    bool? isEmployee,
    TransferOrder? newTransferOrder,
  }) =>
      TransferOrdersUiState(
        isLoading: isLoading ?? this.isLoading,
        transferOrders: transferOrders ?? this.transferOrders,
        filterStatus: filterStatus ?? this.filterStatus,
        isEmployee: isEmployee ?? this.isEmployee,
        newTransferOrder: newTransferOrder ?? this.newTransferOrder,
      );
}
