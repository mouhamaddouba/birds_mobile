enum DashboardPageEnum {
  birds(
    key: 'birds',
  ),
  article(
    key: 'article',
  ),
  account(
    key: 'account',
  ),
  ;

  final String key;

  const DashboardPageEnum({
    required this.key,
  });
}
