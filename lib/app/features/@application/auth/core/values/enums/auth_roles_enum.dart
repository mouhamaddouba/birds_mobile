enum AuthRolesEnum {
  manager(
    key: 'manager',
  ),
  employee(
    key: 'employee',
  ),
  ;

  final String key;

  const AuthRolesEnum({
    required this.key,
  });

  static List<String> get canOrder => [
        manager.key,
      ];
}
