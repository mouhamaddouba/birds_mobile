enum DashboardPageEnum {
  birds(
    key: 'birds',
  ),
  breeding(
    key: 'breeding',
  ),
  health(
    key: 'health',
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
