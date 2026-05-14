import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../repositories/home_repository.dart';

class DeleteCardUseCase {
  final HomeRepository _repository;
  const DeleteCardUseCase(this._repository);

  Future<Either<Failure, void>> call(String id) =>
      _repository.deleteCard(id);
}
