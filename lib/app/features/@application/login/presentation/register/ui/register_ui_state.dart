import 'package:flutter/foundation.dart' show immutable;

@immutable
class RegisterUiState {
  final bool isLoading;

  final bool isPasswordShown;
  final bool isConfirmPasswordShown;

  final String name;
  final String phoneNumberOrEmail;
  final String password;
  final String confirmPassword;

  const RegisterUiState({
    required this.isLoading,
    required this.isPasswordShown,
    required this.isConfirmPasswordShown,
    required this.name,
    required this.phoneNumberOrEmail,
    required this.password,
    required this.confirmPassword,
  });

  const RegisterUiState.defaultObj()
      : this(
          isLoading: false,
          isPasswordShown: false,
          isConfirmPasswordShown: false,
          name: '', // mohammed@birds.com, ahmad@birds.com
          phoneNumberOrEmail: '', // mohammed@birds.com, ahmad@birds.com
          password: '', // 12121212
          confirmPassword: '', // 12121212
        );

  RegisterUiState copyWith({
    bool? isLoading,
    bool? isPasswordShown,
    bool? isConfirmPasswordShown,
    String? name,
    String? phoneNumberOrEmail,
    String? password,
    String? confirmPassword,
  }) =>
      RegisterUiState(
        isLoading: isLoading ?? this.isLoading,
        isPasswordShown: isPasswordShown ?? this.isPasswordShown,
        isConfirmPasswordShown: isConfirmPasswordShown ?? this.isConfirmPasswordShown,
        name: name ?? this.name,
        phoneNumberOrEmail: phoneNumberOrEmail ?? this.phoneNumberOrEmail,
        password: password ?? this.password,
        confirmPassword: confirmPassword ?? this.confirmPassword,
      );
}
