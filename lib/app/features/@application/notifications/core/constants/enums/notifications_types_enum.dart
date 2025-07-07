enum NotificationsTypesEnum {
  topic(
    key: 'Topic',
  ),
  specificUsers(
    key: 'SpecificUsers',
  ),
  ;

  final String key;

  const NotificationsTypesEnum({
    required this.key,
  });
}
