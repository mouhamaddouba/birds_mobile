import 'package:bird_matching_app/app/features/models/branch.dart';
import 'package:bird_matching_app/app/features/models/product_collection.dart';
import 'package:bird_matching_app/app/features/models/repo.dart';

class DashboardUiState {
  final bool isLoading;
  final String currentPageKey;

  final List<Repo> repos;
  final List<Branch> branches;
  final List<ProductCollection> collections;

  final bool? isEmployee;

  DashboardUiState({
    required this.isLoading,
    required this.currentPageKey,
    required this.repos,
    required this.branches,
    required this.collections,
    required this.isEmployee,
  });

  DashboardUiState.defaultObj()
      : this(
          isLoading: true,
          currentPageKey: '',
          repos: const [],
          branches: const [],
          collections: const [],
          isEmployee: null,
        );

  DashboardUiState copyWith({
    bool? isLoading,
    String? currentPageKey,
    List<Repo>? repos,
    List<Branch>? branches,
    List<ProductCollection>? collections,
    bool? isEmployee,
  }) =>
      DashboardUiState(
        isLoading: isLoading ?? this.isLoading,
        currentPageKey: currentPageKey ?? this.currentPageKey,
        repos: repos ?? this.repos,
        branches: branches ?? this.branches,
        collections: collections ?? this.collections,
        isEmployee: isEmployee ?? this.isEmployee,
      );
}
