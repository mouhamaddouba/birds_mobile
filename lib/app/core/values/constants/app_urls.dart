import 'package:bird_matching_app/app/core/env/env_configs.dart';

abstract class AppUrls {
  static var serverUrl = EnvConfigs.serverUrl;
  static var apiUrl = '$serverUrl/api/v1/';

  static String get settingsGeneral => 'info/get';

  static String get repos => 'repos/getAll';

  static String get branches => 'branches/getAll';

  static String get collections => 'collections/getAll';

  ///region Auth
  static String get login => 'auth/login';

  static String get register => 'auth/register';

  static String get forgotPassword => 'auth/forgotPassword';

  static String get logout => 'logout';

  static String get changePassword => 'changePassword';

  ///region Dashboard
  static String get colors => 'birds/colors/getAll';

  static String get markings => 'birds/markings/getAll';

  static String get parents => 'birds/parents/getAll';

  ///endregion Auth

  static String get accountUpdate => 'account/update';

  static String get sendMessage => 'sendMessage';

  ///region Products

  static String get productsUpsert => 'employee/products/upsert';

  static String productsGet(
    int id,
  ) =>
      'products/get?id=$id';

  static String productsGetAll(
    String? search,
    int? repoId,
    int? typeId,
  ) =>
      'products/getAll?'
      '${search != null ? 'search=$search' : ''}'
      '${repoId != null ? '&repoId=$repoId' : ''}'
      '${typeId != null ? '&typeId=$typeId' : ''}';

  ///endregion Products

  ///region Cart

  static String get cartUpsert => 'cartItems/upsert';

  static String cartDelete(
    int id,
  ) =>
      'cartItems/delete?id=$id';

  static String get cartGetAll => 'cartItems/getAll';

  ///endregion Cart

  ///region Employee

  // Orders

  static String get orders => 'transferOrders/getAll';

  static String ordersNonCompliant(
    int id,
  ) =>
      'employee/transferOrders/nonCompliant?id=$id';

  static String ordersPrepare(
    int id,
  ) =>
      'employee/transferOrders/prepare?id=$id';

  static String ordersChangeStatus(
    int id,
    String status,
  ) =>
      'employee/transferOrders/changeStatus?id=$id&status=$status';

  // Transfer Orders

  static String get transferOrdersInsert => 'transferRequests/insert';

  // Manager isNew: null
  // Employee isNew: true, false
  static String transferOrders(
    bool? isNew,
  ) =>
      'transferRequests/getAll?'
      '${isNew != null ? 'isNew=${isNew ? 1 : 0}' : ''}';

  static String transferOrdersReject(
    int id,
  ) =>
      'employee/transferRequests/reject?id=$id';

  static String transferOrdersAccept(
    int id,
  ) =>
      'employee/transferRequests/accept?id=$id';

  static String transferOrdersChangeStatus(
    int id,
    String status,
  ) =>
      'employee/transferRequests/changeStatus?id=$id&status=$status';

  static String get ordersInsert => 'transferOrders/insert';

  ///endregion Employee

  ///region Notifications

  static String get notificationsGetAll => 'notifications/getAll';

  static String notificationsGet(
    int id,
  ) =>
      'notifications/get?id=$id';

  ///endregion Notifications
}

extension StringsExtension on String {
  String get toUrl => '${AppUrls.serverUrl}$this';
}
