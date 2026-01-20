import 'package:dartz/dartz.dart';
import 'package:birds_mobile/app/core/data/data_state.dart';
import 'package:birds_mobile/app/core/error/exception_mappers.dart';
import 'package:birds_mobile/app/core/error/exceptions.dart';
import 'package:birds_mobile/app/core/error/failures.dart';
import 'package:birds_mobile/app/core/log/app_log_utils.dart';
import 'package:birds_mobile/app/features/@application/settings/domain/entities/mappers/general_setting_mappers.dart';

import '../../domain/entities/general_setting.dart';
import '../../domain/repositories/settings_repository.dart';
import '../data_sources/settings_remote_data_source.dart';

class SettingsRepositoryImpl implements SettingsRepository {
  final SettingsRemoteDataSource _remoteDataSource;

  SettingsRepositoryImpl({
    required SettingsRemoteDataSource remoteDataSource,
  }) : _remoteDataSource = remoteDataSource;

  @override
  Future<Either<Failure, DataState<GeneralSetting>>> general() async {
    try {
      final remoteDataState = await _remoteDataSource.general();

      return Right(
        DataState.done(
          data: remoteDataState!.data.toDomain,
          paging: remoteDataState.pagedList,
          key: remoteDataState.key,
          message: remoteDataState.message,
        ),
      );
    } on ServerException catch (exception) {
      AppLogUtils.errorLog(
        exception: exception,
      );

      return Left(
        exception.toFailure,
      );
    } catch (exception) {
      AppLogUtils.errorLog(
        exception: exception,
      );

      return Left(
        Failure(
          message: exception.toString(),
        ),
      );
    }
  }
}
