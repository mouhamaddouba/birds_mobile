enum NotificationsTopicsEnum {
  app(
    key: 'App',
  ),
  admin(
    key: 'Admin',
  ),
  teacher(
    key: 'Teacher',
  ),
  client(
    key: 'Client',
  ),
  pointOfSale(
    key: 'PointOfSale',
  ),
  ;

  final String key;

  const NotificationsTopicsEnum({
    required this.key,
  });
}
