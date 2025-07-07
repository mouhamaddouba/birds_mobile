import 'package:dartz/dartz.dart';
import 'package:bird_matching_app/app/core/data/data_state.dart';
import 'package:bird_matching_app/app/core/error/failures.dart';

import '../entities/notification.dart';

abstract class NotificationsRepository {
  Future<Either<Failure, DataState<List<Notification>>>> getAll({
    required int pageSize,
    required int pageNumber,
    required bool withPaging,
    required String search,
    required bool withDeleted,
    required String topic,
    required String type,
  });

  Future<Either<Failure, DataState<Notification>>> get({
    required int id,
  });
}
