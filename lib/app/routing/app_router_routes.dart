import 'package:birds_mobile/app/features/@application/account/presentation/account_update/account_update_page.dart';
import 'package:birds_mobile/app/features/@application/account/presentation/app_about/app_about_page.dart';
import 'package:birds_mobile/app/features/@application/account/presentation/app_contact/app_contact_page.dart';
import 'package:birds_mobile/app/features/@application/account/presentation/app_privacy/app_privacy_page.dart';
import 'package:birds_mobile/app/features/@application/account/presentation/password_update/password_update_page.dart';
import 'package:birds_mobile/app/features/@application/articles/presentation/article_details/article_details_page.dart';
import 'package:birds_mobile/app/features/@application/auth/presentation/forget_password/forget_password_page.dart';
import 'package:birds_mobile/app/features/@application/auth/presentation/login/login_page.dart';
import 'package:birds_mobile/app/features/@application/auth/presentation/register/register_page.dart';
import 'package:birds_mobile/app/features/@application/birds/birds_upsert/bird_upsert_controller.dart';
import 'package:birds_mobile/app/features/@application/birds/birds_upsert/bird_upsert_page.dart';
import 'package:birds_mobile/app/features/@application/birds/birds_upsert/providers/bird_upsert_controller_provider.dart';
import 'package:birds_mobile/app/features/@application/breeding/presentation/breeding_upsert/breeding_upsert_controller.dart';
import 'package:birds_mobile/app/features/@application/breeding/presentation/breeding_upsert/providers/breeding_upsert_controller_provider.dart';
import 'package:birds_mobile/app/features/@application/vaccines/presentaion/vaccines/vaccines_page.dart';
import 'package:birds_mobile/app/features/@application/dosage_tasks/presentation/dosage_tasks/dosage_tasks_page.dart';
import 'package:birds_mobile/app/features/@application/dosage_tasks/presentation/dosage_task_details/dosage_task_details_page.dart';

import 'package:birds_mobile/app/features/@application/pedigree/presentation/pedigree_details/pedigree_details_page.dart';
import 'package:birds_mobile/app/features/@application/pedigree/presentation/pedigree_list/pedigree_list_page.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../features/@application/birds/birds/models/bird.dart';
import '../features/@application/breeding/presentation/breeding_list/breeding_list_page.dart';
import '../features/@application/breeding/presentation/breeding_upsert/breeding_upsert_page.dart';
import '../features/@application/birds/foster_schedule/presentation/foster_schedule_page.dart';
import '../features/@application/dashboard/presentation/dashboard/dashboard_page.dart';
import '../features/@application/diseases/models/disease.dart';
import '../features/@application/diseases/presentation/diseases/diseases_page.dart';
import '../features/@application/diseases/presentation/diseases_upsert/diseases_upsert_page.dart';
import '../features/@application/preventions/models/prevention.dart';
import '../features/@application/preventions/presentation/prevention_upsert/prevention_upsert_page.dart';
import '../features/@application/preventions/presentation/preventions/preventions_page.dart';
import '../features/@application/splash/presentation/splash/splash_page.dart';
import '../features/@application/vaccines/presentaion/model/vaccine.dart';
import '../features/@application/vaccines/presentaion/vaccine_upsert/vaccine_upsert_page.dart';
import '../global_widgets/app_error_widget.dart';
import 'app_router_keys.dart';

part 'app_router_enum.dart';

abstract class AppRouterRoutes {
  static final routes = [
    /// Root
    GoRoute(
      path: AppRouterEnum.root.path,
      name: AppRouterEnum.root.name,
      redirect: (
        BuildContext context,
        GoRouterState state,
      ) {
        return AppRouterEnum.splash.path;
      },
    ),

    /// Splash
    GoRoute(
      path: AppRouterEnum.splash.path,
      name: AppRouterEnum.splash.name,
      builder: (
        BuildContext context,
        GoRouterState state,
      ) {
        return SplashPage();
      },
    ),

    /// Login
    GoRoute(
      path: AppRouterEnum.login.path,
      name: AppRouterEnum.login.name,
      builder: (
        BuildContext context,
        GoRouterState state,
      ) {
        return LoginPage();
      },
    ),

    /// Register
    GoRoute(
      path: AppRouterEnum.register.path,
      name: AppRouterEnum.register.name,
      builder: (
        BuildContext context,
        GoRouterState state,
      ) {
        return RegisterPage();
      },
    ),

    /// Forget Password
    GoRoute(
      path: AppRouterEnum.forgetPassword.path,
      name: AppRouterEnum.forgetPassword.name,
      builder: (
        BuildContext context,
        GoRouterState state,
      ) {
        return ForgetPasswordPage();
      },
    ),

    /// Dashboard
    GoRoute(
      path: AppRouterEnum.dashboard.path,
      name: AppRouterEnum.dashboard.name,
      builder: (
        BuildContext context,
        GoRouterState state,
      ) {
        return DashboardPage();
      },
    ),

    /// Bird Upsert
    GoRoute(
      path: AppRouterEnum.upsertBird.path,
      name: AppRouterEnum.upsertBird.name,
      builder: (
        BuildContext context,
        GoRouterState state,
      ) {
        if (state.extra != null && state.extra is Map<String, dynamic>) {
          final extra = state.extra as Map<String, dynamic>;

          final id = extra[AppRouterKeys.id] as int?;
          final isFoster = extra[AppRouterKeys.isFoster] as bool;
          final year = extra[AppRouterKeys.year] as int?;
          final sire = extra[AppRouterKeys.sire] as Bird?;
          final dam = extra[AppRouterKeys.dam] as Bird?;

          return ProviderScope(
            overrides: [
              birdUpsertControllerProvider.overrideWith(
                () => BirdUpsertController(),
              ),
            ],
            child: BirdUpsertPage(
              id: id,
              isFoster: isFoster,
              year: year,
              sire: sire,
              dam: dam,
            ),
          );
        }

        return const AppErrorWidget(
          message: 'Extra error',
        );
      },
    ),

    /// Article details
    GoRoute(
      path: AppRouterEnum.articleDetails.path,
      name: AppRouterEnum.articleDetails.name,
      builder: (
        BuildContext context,
        GoRouterState state,
      ) {
        if (state.extra != null && state.extra is Map<String, dynamic>) {
          final extra = state.extra as Map<String, dynamic>;

          final id = extra[AppRouterKeys.id] as int;

          return ArticleDetailsPage(
            id: id,
          );
        }

        return const AppErrorWidget(
          message: 'Extra error',
        );
      },
    ),

    /// Vaccine upsert
    GoRoute(
      path: AppRouterEnum.vaccineUpsert.path,
      name: AppRouterEnum.vaccineUpsert.name,
      builder: (
        BuildContext context,
        GoRouterState state,
      ) {
        if (state.extra != null && state.extra is Map<String, dynamic>) {
          final extra = state.extra as Map<String, dynamic>;

          final vaccine = extra[AppRouterKeys.vaccine] as Vaccine?;
          final vaccineTypes = extra[AppRouterKeys.vaccineTypes] as List<VaccineType>?;

          return VaccineUpsertPage(
            vaccine: vaccine,
            vaccineTypes: vaccineTypes,
          );
        }

        return const AppErrorWidget(
          message: 'Extra error',
        );
      },
    ),

    /// Vaccines
    GoRoute(
      path: AppRouterEnum.vaccines.path,
      name: AppRouterEnum.vaccines.name,
      builder: (
        BuildContext context,
        GoRouterState state,
      ) {
        if (state.extra != null && state.extra is Map<String, dynamic>) {
          final extra = state.extra as Map<String, dynamic>;

          final bird = extra[AppRouterKeys.bird] as Bird?;

          return VaccinesPage(
            bird: bird,
          );
        }

        return const AppErrorWidget(
          message: 'Extra error',
        );
      },
    ),

    /// preventions upsert
    GoRoute(
      path: AppRouterEnum.preventionUpsert.path,
      name: AppRouterEnum.preventionUpsert.name,
      builder: (
        BuildContext context,
        GoRouterState state,
      ) {
        if (state.extra != null && state.extra is Map<String, dynamic>) {
          final extra = state.extra as Map<String, dynamic>;

          final prevention = extra[AppRouterKeys.prevention] as Prevention?;
          final preventionTypes = extra[AppRouterKeys.preventionTypes] as List<PreventionType>;

          return PreventionUpsertPage(
            prevention: prevention,
            preventionTypes: preventionTypes,
          );
        }

        return const AppErrorWidget(
          message: 'Extra error',
        );
      },
    ),

    /// Preventions
    GoRoute(
      path: AppRouterEnum.preventions.path,
      name: AppRouterEnum.preventions.name,
      builder: (
        BuildContext context,
        GoRouterState state,
      ) {
        if (state.extra != null && state.extra is Map<String, dynamic>) {
          final extra = state.extra as Map<String, dynamic>;

          final bird = extra[AppRouterKeys.bird] as Bird?;

          return PreventionsPage(
            bird: bird,
          );
        }

        return const AppErrorWidget(
          message: 'Extra error',
        );
      },
    ),

    /// Disease upsert
    GoRoute(
      path: AppRouterEnum.diseaseUpsert.path,
      name: AppRouterEnum.diseaseUpsert.name,
      builder: (
        BuildContext context,
        GoRouterState state,
      ) {
        if (state.extra != null && state.extra is Map<String, dynamic>) {
          final extra = state.extra as Map<String, dynamic>;

          final disease = extra[AppRouterKeys.disease] as Disease?;
          final diseaseTypes = extra[AppRouterKeys.diseaseTypes] as List<DiseaseType>;

          return DiseaseUpsertPage(
            disease: disease,
            diseaseTypes: diseaseTypes,
          );
        }

        return const AppErrorWidget(
          message: 'Extra error',
        );
      },
    ),

    /// Diseases
    GoRoute(
      path: AppRouterEnum.diseases.path,
      name: AppRouterEnum.diseases.name,
      builder: (
        BuildContext context,
        GoRouterState state,
      ) {
        if (state.extra != null && state.extra is Map<String, dynamic>) {
          final extra = state.extra as Map<String, dynamic>;

          final bird = extra[AppRouterKeys.bird] as Bird?;

          return DiseasesPage(
            bird: bird,
          );
        }

        return const AppErrorWidget(
          message: 'Extra error',
        );
      },
    ),

    /// AccountUpdate
    GoRoute(
      path: AppRouterEnum.accountUpdate.path,
      name: AppRouterEnum.accountUpdate.name,
      builder: (
        BuildContext context,
        GoRouterState state,
      ) {
        return AccountUpdatePage();
      },
    ),

    /// PasswordUpdate
    GoRoute(
      path: AppRouterEnum.passwordUpdate.path,
      name: AppRouterEnum.passwordUpdate.name,
      builder: (
        BuildContext context,
        GoRouterState state,
      ) {
        return PasswordUpdatePage();
      },
    ),

    /// AppAbout
    GoRoute(
      path: AppRouterEnum.appAbout.path,
      name: AppRouterEnum.appAbout.name,
      builder: (
        BuildContext context,
        GoRouterState state,
      ) {
        return AppAboutPage();
      },
    ),

    /// AppPrivacy
    GoRoute(
      path: AppRouterEnum.appPrivacy.path,
      name: AppRouterEnum.appPrivacy.name,
      builder: (
        BuildContext context,
        GoRouterState state,
      ) {
        return AppPrivacyPage();
      },
    ),

    /// AppContact
    GoRoute(
      path: AppRouterEnum.appContact.path,
      name: AppRouterEnum.appContact.name,
      builder: (
        BuildContext context,
        GoRouterState state,
      ) {
        return AppContactPage();
      },
    ),

    /// Breeding
    GoRoute(
      path: AppRouterEnum.breeding.path,
      name: AppRouterEnum.breeding.name,
      builder: (
        BuildContext context,
        GoRouterState state,
      ) {
        return const BreedingListPage();
      },
    ),

    /// Breeding Upsert
    GoRoute(
      path: AppRouterEnum.upsertBreeding.path,
      name: AppRouterEnum.upsertBreeding.name,
      builder: (
        BuildContext context,
        GoRouterState state,
      ) {
        int? id;

        if (state.extra != null && state.extra is Map<String, dynamic>) {
          final extra = state.extra as Map<String, dynamic>;

          id = extra[AppRouterKeys.id] as int?;
        }

        return ProviderScope(
          overrides: [
            breedingUpsertControllerProvider.overrideWith(
              () => BreedingUpsertController(),
            ),
          ],
          child: BreedingUpsertPage(
            id: id,
          ),
        );
      },
    ),

    /// Foster Schedule
    GoRoute(
      path: AppRouterEnum.fosterSchedule.path,
      name: AppRouterEnum.fosterSchedule.name,
      builder: (
        BuildContext context,
        GoRouterState state,
      ) {
        return const FosterSchedulePage();
      },
    ),

    /// Dosage Tasks
    GoRoute(
      path: AppRouterEnum.dosageTasks.path,
      name: AppRouterEnum.dosageTasks.name,
      builder: (
        BuildContext context,
        GoRouterState state,
      ) {
        return const DosageTasksPage();
      },
    ),

    /// Dosage Task Details
    GoRoute(
      path: AppRouterEnum.dosageTaskDetails.path,
      name: AppRouterEnum.dosageTaskDetails.name,
      builder: (
        BuildContext context,
        GoRouterState state,
      ) {
        if (state.extra != null && state.extra is Map<String, dynamic>) {
          final extra = state.extra as Map<String, dynamic>;
          final id = extra[AppRouterKeys.id] as int;
          return DosageTaskDetailsPage(
            taskId: id,
          );
        }
        return const AppErrorWidget(
          message: 'Extra error',
        );
      },
    ),

    /// Pedigree
    GoRoute(
      path: AppRouterEnum.pedigree.path,
      name: AppRouterEnum.pedigree.name,
      builder: (
        BuildContext context,
        GoRouterState state,
      ) {
        return const PedigreeListPage();
      },
    ),

    /// Pedigree Details
    GoRoute(
      path: AppRouterEnum.pedigreeDetails.path,
      name: AppRouterEnum.pedigreeDetails.name,
      builder: (
        BuildContext context,
        GoRouterState state,
      ) {
        if (state.extra != null && state.extra is Map<String, dynamic>) {
          final extra = state.extra as Map<String, dynamic>;

          final id = extra[AppRouterKeys.id] as int;

          return PedigreeDetailsPage(
            birdId: id,
          );
        }

        return const AppErrorWidget(
          message: 'Extra error',
        );
      },
    ),
  ];
}
