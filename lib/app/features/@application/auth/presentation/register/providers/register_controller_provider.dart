import 'package:bird_matching_app/app/features/@application/auth/presentation/register/register_controller.dart';
import 'package:bird_matching_app/app/features/@application/auth/presentation/register/ui/register_ui_state.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

final registerControllerProvider = NotifierProvider.autoDispose<RegisterController, RegisterUiState>(
  () {
    return RegisterController();
  },
);
