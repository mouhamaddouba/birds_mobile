import '../../birds/models/bird.dart';

class SpotlightUiState {
  final String query;
  final bool isLoading;
  final List<Bird> results;

  const SpotlightUiState({
    required this.query,
    required this.isLoading,
    required this.results,
  });

  factory SpotlightUiState.defaultObj() => const SpotlightUiState(
        query: '',
        isLoading: false,
        results: [],
      );

  SpotlightUiState copyWith({
    String? query,
    bool? isLoading,
    List<Bird>? results,
  }) =>
      SpotlightUiState(
        query: query ?? this.query,
        isLoading: isLoading ?? this.isLoading,
        results: results ?? this.results,
      );
}
