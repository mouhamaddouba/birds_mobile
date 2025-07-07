import 'package:flutter/foundation.dart' show immutable;

@immutable
class ForgetPasswordUiState {
  final bool isLoading;
  final String phoneNumberOrEmail;

  const ForgetPasswordUiState({
    required this.isLoading,
    required this.phoneNumberOrEmail,
  });

  const ForgetPasswordUiState.defaultObj()
      : this(
          isLoading: false,
          phoneNumberOrEmail: '',
        );

  ForgetPasswordUiState copyWith({
    bool? isLoading,
    String? phoneNumberOrEmail,
  }) =>
      ForgetPasswordUiState(
        isLoading: isLoading ?? this.isLoading,
        phoneNumberOrEmail: phoneNumberOrEmail ?? this.phoneNumberOrEmail,
      );
}
