import 'package:dartz/dartz.dart';
import 'package:bird_matching_app/app/core/data/data_state.dart';
import 'package:bird_matching_app/app/core/error/failures.dart';
import 'package:bird_matching_app/app/core/use_case/use_case.dart';

import '../entities/notification.dart';
import '../repositories/notifications_repository.dart';

class NotificationsGetUseCase extends UseCase<DataState<Notification>, Params> {
  final NotificationsRepository _repository;

  NotificationsGetUseCase({
    required NotificationsRepository repository,
  }) : _repository = repository;

  @override
  Future<Either<Failure, DataState<Notification>>> call(
    Params params,
  ) {
    return _repository.get(
      id: params.id,
    );
  }
}

class Params {
  final int id;

  Params({
    required this.id,
  });
}
