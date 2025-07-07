class PasswordUpdateUiState {
  final String currentPassword;
  final String newPassword;
  final String confirmNewPassword;

  PasswordUpdateUiState({
    required this.currentPassword,
    required this.newPassword,
    required this.confirmNewPassword,
  });

  PasswordUpdateUiState.defaultObj()
      : this(
          currentPassword: '',
          newPassword: '',
          confirmNewPassword: '',
        );

  PasswordUpdateUiState copyWith({
    String? currentPassword,
    String? newPassword,
    String? confirmNewPassword,
  }) =>
      PasswordUpdateUiState(
        currentPassword: currentPassword ?? this.currentPassword,
        newPassword: newPassword ?? this.newPassword,
        confirmNewPassword: confirmNewPassword ?? this.confirmNewPassword,
      );

  @override
  String toString() {
    return 'PasswordUpdateUiState(currentPassword: $currentPassword, newPassword: $newPassword, confirmNewPassword: $confirmNewPassword)';
  }
}
