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

  // Forget Password
  forgetPassword(
    path: '/forgetPassword',
    name: 'forgetPassword',
  ),

  // Dashboard
  dashboard(
    path: '/dashboard',
    name: 'dashboard',
  ),

  // Dashboard
  upsertBird(
    path: '/upsertBird',
    name: 'upsertBird',
  ),

  // ArticleDetails
  articleDetails(
    path: '/articleDetails',
    name: 'articleDetails',
  ),

  // Vaccines Upsert
  vaccineUpsert(
    path: '/vaccineUpsert',
    name: 'vaccineUpsert',
  ),

  // Vaccines
  vaccines(
    path: '/vaccines',
    name: 'vaccines',
  ),

  // Prevention Upsert
  preventionUpsert(
    path: '/preventionUpsert',
    name: 'preventionUpsert',
  ),

  // Preventions
  preventions(
    path: '/preventions',
    name: 'preventions',
  ),

  // Disease Upsert
  diseaseUpsert(
    path: '/diseaseUpsert',
    name: 'diseaseUpsert',
  ),

  // Diseases
  diseases(
    path: '/diseases',
    name: 'diseases',
  ),

  // Account Update
  accountUpdate(
    path: '/accountUpdate',
    name: 'accountUpdate',
  ),

  // Password Update
  passwordUpdate(
    path: '/passwordUpdate',
    name: 'passwordUpdate',
  ),

  // App About
  appAbout(
    path: '/appAbout',
    name: 'appAbout',
  ),

  // App Privacy
  appPrivacy(
    path: '/appPrivacy',
    name: 'appPrivacy',
  ),

  // App Contact
  appContact(
    path: '/appContact',
    name: 'appContact',
  ),

  // Breeding
  breeding(
    path: '/breeding',
    name: 'breeding',
  ),

  // Breeding Upsert
  upsertBreeding(
    path: '/upsertBreeding',
    name: 'upsertBreeding',
  ),

  // Foster Schedule
  fosterSchedule(
    path: '/fosterSchedule',
    name: 'fosterSchedule',
  ),

  // Dosage Tasks
  dosageTasks(
    path: '/dosageTasks',
    name: 'dosageTasks',
  ),

  // Dosage Task Details
  dosageTaskDetails(
    path: '/dosageTaskDetails',
    name: 'dosageTaskDetails',
  ),

  // Pedigree
  pedigree(
    path: '/pedigree',
    name: 'pedigree',
  ),

  // Pedigree Details
  pedigreeDetails(
    path: '/pedigreeDetails',
    name: 'pedigreeDetails',
  ),
  ;

  final String path;
  final String name;

  const AppRouterEnum({
    required this.path,
    required this.name,
  });
}
