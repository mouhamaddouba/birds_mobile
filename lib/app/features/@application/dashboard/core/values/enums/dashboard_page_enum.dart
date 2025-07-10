enum DashboardPageEnum {
  birds(
    key: 'birds',
  ),
  article(
    key: 'article',
  ),
  // products(
  //   key: 'products',
  // ),
  // orders(
  //   key: 'orders',
  // ),
  // productAdd(
  //   key: 'productAdd',
  // ),
  // cart(
  //   key: 'cart',
  // ),
  // transferOrders(
  //   key: 'transferOrders',
  // ),
  account(
    key: 'account',
  ),
  ;

  final String key;

  const DashboardPageEnum({
    required this.key,
  });
}
