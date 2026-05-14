import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/card_entity.dart';
import '../../domain/usecases/get_cards_usecase.dart';
import '../../domain/usecases/add_card_usecase.dart';
import '../../domain/usecases/delete_card_usecase.dart';

// ── State ──────────────────────────────────────────────────────────────────────
sealed class HomeState {
  const HomeState();
}

class HomeInitial extends HomeState {
  const HomeInitial();
}

class HomeLoading extends HomeState {
  const HomeLoading();
}

class HomeLoaded extends HomeState {
  final List<CardEntity> cards;
  const HomeLoaded(this.cards);
}

class HomeError extends HomeState {
  final String message;
  const HomeError(this.message);
}

// ── ViewModel ──────────────────────────────────────────────────────────────────
class HomeViewModel extends StateNotifier<HomeState> {
  final GetCardsUseCase _getCardsUseCase;
  final AddCardUseCase _addCardUseCase;
  final DeleteCardUseCase _deleteCardUseCase;

  HomeViewModel({
    required GetCardsUseCase getCardsUseCase,
    required AddCardUseCase addCardUseCase,
    required DeleteCardUseCase deleteCardUseCase,
  })  : _getCardsUseCase = getCardsUseCase,
        _addCardUseCase = addCardUseCase,
        _deleteCardUseCase = deleteCardUseCase,
        super(const HomeInitial());

  Future<void> loadCards() async {
    state = const HomeLoading();
    final result = await _getCardsUseCase();
    result.fold(
      (failure) => state = HomeError(failure.message),
      (cards)    => state = HomeLoaded(cards),
    );
  }

  Future<void> addCard({
    required String label,
    required String currency,
    String? colorHex,
  }) async {
    // Optionally keep existing cards and show a small loader, 
    // or just show full loading. For simplicity:
    final result = await _addCardUseCase(AddCardParams(
      label: label,
      currency: currency,
      colorHex: colorHex,
    ));

    result.fold(
      (failure) => state = HomeError(failure.message),
      (_) => loadCards(), // Reload list after success
    );
  }

  Future<void> deleteCard(String id) async {
    final result = await _deleteCardUseCase(id);
    result.fold(
      (failure) => state = HomeError(failure.message),
      (_) => loadCards(), // Reload list after success
    );
  }
}
