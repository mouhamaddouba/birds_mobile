import 'package:dartz/dartz.dart';
import 'package:birds_mobile/app/core/data/data_state.dart';
import 'package:birds_mobile/app/core/error/failures.dart';

import '../entities/general_setting.dart';

abstract class SettingsRepository {
  Future<Either<Failure, DataState<GeneralSetting>>> general();
}
