import 'package:dartz/dartz.dart';
import 'package:bird_matching_app/app/core/data/data_state.dart';
import 'package:bird_matching_app/app/core/error/exception_mappers.dart';
import 'package:bird_matching_app/app/core/error/exceptions.dart';
import 'package:bird_matching_app/app/core/error/failures.dart';
import 'package:bird_matching_app/app/core/log/app_log_utils.dart';

import '../../domain/entities/notification.dart';
import '../../domain/entities/mappers/notification_mappers.dart';
import '../../domain/repositories/notifications_repository.dart';
import '../data_sources/notifications_remote_data_source.dart';



class NotificationsRepositoryImpl implements NotificationsRepository {
  final NotificationsRemoteDataSource _remoteDataSource;

  NotificationsRepositoryImpl({
    required NotificationsRemoteDataSource remoteDataSource,
  }) : _remoteDataSource = remoteDataSource;

  @override
  Future<Either<Failure, DataState<List<Notification>>>> getAll({
    required int pageSize,
    required int pageNumber,
    required bool withPaging,
    required String search,
    required bool withDeleted,
    required String topic,
    required String type,
  }) async {
    try {
      final remoteDataState = await _remoteDataSource.getAll(
        pageSize: pageSize,
        pageNumber: pageNumber,
        withPaging: withPaging,
        search: search,
        withDeleted: withDeleted,
        topic: topic,
        type: type,
      );

      final domainDataList = remoteDataState!.data.toDomainList;

      return Right(
        DataState.done(
          data: domainDataList,
          paging: remoteDataState.pagedList,
          key: remoteDataState.key,
          message: remoteDataState.message,
        ),
      );
    } on LocalException catch (exception) {
      return Left(
        exception.toFailure,
      );
    } on ServerException catch (exception) {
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

  @override
  Future<Either<Failure, DataState<Notification>>> get({
    required int id,
  }) async {
    try {
      final remoteDataState = await _remoteDataSource.get(
        id: id,
      );

      return Right(
        DataState.done(
          data: remoteDataState!.data.toDomain,
          paging: remoteDataState.pagedList,
          key: remoteDataState.key,
          message: remoteDataState.message,
        ),
      );
    } on LocalException catch (exception) {
      return Left(
        exception.toFailure,
      );
    } on ServerException catch (exception) {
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
