import 'package:dartz/dartz.dart';
import 'package:bird_matching_app/app/core/data/data_state.dart';
import 'package:bird_matching_app/app/core/error/failures.dart';

import '../entities/general_setting.dart';

abstract class SettingsRepository {
  Future<Either<Failure, DataState<GeneralSetting>>> general();
}
