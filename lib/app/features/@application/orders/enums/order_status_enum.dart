import 'package:collection/collection.dart';

enum OrderStatusEnum {
  pending(
    code: 'PENDING',
    text: 'Pending',
    arabicText: 'جديدة',
    description: 'بانتظار الموافقة',
    nextDescription: 'تم استلام الطلب',
    displayOrder: 0,
  ),
  accepted(
    code: 'ACCEPTED',
    text: 'Accepted',
    arabicText: 'تم استلامها',
    description: 'تم استلام الطلب',
    nextDescription: 'يتم تجهيز الطلب',
    displayOrder: 1,
  ),
  ready(
    code: 'READY',
    text: 'Ready',
    arabicText: 'جاهزة',
    description: 'طلبك جاهز',
    nextDescription: 'تم تسليم الطلب للنقل',
    displayOrder: 2,
  ),
  shipped(
    code: 'SHIPPED',
    text: 'Shipped',
    arabicText: 'تم الشحن',
    description: 'طلبك في الطريق',
    nextDescription: 'في عملية النقل',
    displayOrder: 3,
  ),
  delivered(
    code: 'DELIVERED',
    text: 'Delivered',
    arabicText: 'تم التوصيل',
    description: 'تم التوصيل',
    nextDescription: 'تم تسليم الطلبية بنجاح',
    displayOrder: 4,
  ),
  canceled(
    code: 'CANCELED',
    text: 'Canceled',
    arabicText: 'رفض الطلب',
    description: 'تم الرفض',
    nextDescription: 'الفريق غير متاح حاليا ',
    displayOrder: 5,
  ),
  ;

  final String code;
  final String text;
  final String arabicText;
  final String description;
  final String nextDescription;
  final int displayOrder;

  const OrderStatusEnum({
    required this.code,
    required this.text,
    required this.arabicText,
    required this.description,
    required this.nextDescription,
    required this.displayOrder,
  });

  factory OrderStatusEnum.fromCode(
    String code,
  ) =>
      values.firstWhereOrNull(
        (element) => element.code == code,
      ) ??
      OrderStatusEnum.pending;

  factory OrderStatusEnum.fromArabicText(
    String arabicText,
  ) =>
      values.firstWhereOrNull(
        (element) => element.arabicText == arabicText,
      ) ??
      OrderStatusEnum.pending;
}
