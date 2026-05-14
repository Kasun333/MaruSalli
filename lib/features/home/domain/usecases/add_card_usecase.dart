import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/card_entity.dart';
import '../repositories/home_repository.dart';

class AddCardParams {
  final String label;
  final String currency;
  final String? colorHex;
  const AddCardParams({
    required this.label,
    required this.currency,
    this.colorHex,
  });
}

class AddCardUseCase {
  final HomeRepository _repository;
  const AddCardUseCase(this._repository);

  Future<Either<Failure, CardEntity>> call(AddCardParams params) =>
      _repository.addCard(
        label:    params.label,
        currency: params.currency,
        colorHex: params.colorHex,
      );
}
