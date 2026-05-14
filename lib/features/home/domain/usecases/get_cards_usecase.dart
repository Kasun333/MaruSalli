import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/card_entity.dart';
import '../repositories/home_repository.dart';

class GetCardsUseCase {
  final HomeRepository _repository;
  const GetCardsUseCase(this._repository);

  Future<Either<Failure, List<CardEntity>>> call() =>
      _repository.getCards();
}
