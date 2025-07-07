import 'package:dartz/dartz.dart';
import 'package:bird_matching_app/app/core/data/data_state.dart';
import 'package:bird_matching_app/app/core/error/failures.dart';
import 'package:bird_matching_app/app/core/use_case/use_case.dart';

import '../entities/general_setting.dart';
import '../repositories/settings_repository.dart';

class SettingsGeneralUseCase extends UseCase<DataState<GeneralSetting>, Params> {
  final SettingsRepository _repository;

  SettingsGeneralUseCase({
    required SettingsRepository repository,
  }) : _repository = repository;

  @override
  Future<Either<Failure, DataState<GeneralSetting>>> call(
    Params params,
  ) {
    return _repository.general();
  }
}

class Params {
  Params();
}
