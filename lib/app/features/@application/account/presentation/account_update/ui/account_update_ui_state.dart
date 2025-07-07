import 'dart:io';

import 'package:bird_matching_app/app/features/@application/auth/domain/entities/auth_user_data.dart';

class AccountUpdateUiState {
  final bool isLoading;
  final AuthUserData? userData;
  final File? imageToUpload;

  AccountUpdateUiState({
    required this.isLoading,
    required this.userData,
    required this.imageToUpload,
  });

  AccountUpdateUiState.defaultObj()
      : this(
          isLoading: true,
          userData: null,
          imageToUpload: null,
        );

  AccountUpdateUiState copyWith({
    bool? isLoading,
    AuthUserData? userData,
    File? imageToUpload,
    bool clearImageToUpload = false,
  }) =>
      AccountUpdateUiState(
        isLoading: isLoading ?? this.isLoading,
        userData: userData ?? this.userData,
        imageToUpload: clearImageToUpload ? null : imageToUpload ?? this.imageToUpload,
      );
}
