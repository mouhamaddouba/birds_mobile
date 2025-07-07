import 'package:equatable/equatable.dart';
import 'package:bird_matching_app/app/core/extensions/string_extensions.dart';

import '../values/app_strings.dart';

class Failure extends Equatable {
  final String? key;
  final String message; // Must be translated
  final List<Object?> properties;

  const Failure({
    this.key,
    this.message = AppStrings.failure,
    this.properties = const [],
  });

  @override
  List<Object?> get props => properties;
}

class ServerFailure extends Failure {
  ServerFailure({
    super.key,
    String? message,
  }) : super(
          message: message ?? AppStrings.serverFailure.hardcoded,
        );
}

class LocalFailure extends Failure {
  LocalFailure({
    super.key,
    String? message,
  }) : super(
          message: message ?? AppStrings.localFailure.hardcoded,
        );
}

class NoInternetConnectionFailure extends Failure {
  NoInternetConnectionFailure({
    String? message,
  }) : super(
          message: message ?? AppStrings.noInternetConnection.hardcoded,
        );
}

class SupportInformationFailure extends Failure {
  SupportInformationFailure({
    String? message,
  }) : super(
          message: message ?? AppStrings.supportInformation.hardcoded,
        );
}

class LocationFailure extends Failure {
  LocationFailure({
    String? message,
  }) : super(
          message: message ?? AppStrings.locationFailure.hardcoded,
        );
}
