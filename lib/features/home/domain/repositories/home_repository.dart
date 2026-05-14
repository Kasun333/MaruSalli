import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/card_entity.dart';

abstract interface class HomeRepository {
  Future<Either<Failure, List<CardEntity>>> getCards();
  Future<Either<Failure, CardEntity>> addCard({
    required String label,
    required String currency,
    String? colorHex,
  });
  Future<Either<Failure, void>> deleteCard(String id);
}
