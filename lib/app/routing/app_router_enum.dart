part of 'app_router_routes.dart';

enum AppRouterEnum {
  // Root
  root(
    path: '/',
    name: 'root',
  ),

  // Splash
  splash(
    path: '/splash',
    name: 'splash',
  ),

  // Login
  login(
    path: '/login',
    name: 'login',
  ),

  // Register
  register(
    path: '/register',
    name: 'register',
  ),

  // Register
  forgetPassword(
    path: '/forgetPassword',
    name: 'forgetPassword',
  ),

  // Dashboard
  dashboard(
    path: '/dashboard',
    name: 'dashboard',
  ),

  // ProductUpsert
  productUpsert(
    path: '/productUpsert',
    name: 'productUpsert',
  ),

  // Notifications
  notifications(
    path: '/notifications',
    name: 'notifications',
  ),

  // NotificationDetails
  notificationDetails(
    path: '/notificationDetails',
    name: 'notificationDetails',
  ),

  // ProductDetails
  productDetails(
    path: '/productDetails',
    name: 'productDetails',
  ),

  // AccountUpdate
  accountUpdate(
    path: '/accountUpdate',
    name: 'accountUpdate',
  ),

  // PasswordUpdate
  passwordUpdate(
    path: '/passwordUpdate',
    name: 'passwordUpdate',
  ),

  // AppAbout
  appAbout(
    path: '/appAbout',
    name: 'appAbout',
  ),

  // AppPrivacy
  appPrivacy(
    path: '/appPrivacy',
    name: 'appPrivacy',
  ),

  // AppContact
  appContact(
    path: '/appContact',
    name: 'appContact',
  ),
  ;

  final String path;
  final String name;

  const AppRouterEnum({
    required this.path,
    required this.name,
  });
}
