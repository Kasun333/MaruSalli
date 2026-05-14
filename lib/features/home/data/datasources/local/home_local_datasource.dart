import 'dart:convert';
import 'package:hive/hive.dart';
import '../../../../../core/errors/exceptions.dart';
import '../../models/card_model.dart';

abstract interface class HomeLocalDataSource {
  Future<void> cacheCards(List<CardModel> cards);
  Future<List<CardModel>> getCachedCards();
}

class HomeLocalDataSourceImpl implements HomeLocalDataSource {
  final Box _box;
  static const _key = 'cached_cards';

  const HomeLocalDataSourceImpl(this._box);

  @override
  Future<void> cacheCards(List<CardModel> cards) async {
    try {
      final encoded = jsonEncode(cards.map((c) => c.toJson()).toList());
      await _box.put(_key, encoded);
    } catch (e) {
      throw CacheException(message: 'Failed to cache cards: $e');
    }
  }

  @override
  Future<List<CardModel>> getCachedCards() async {
    try {
      final raw = _box.get(_key) as String?;
      if (raw == null) return [];
      final list = jsonDecode(raw) as List<dynamic>;
      return list
          .map((e) => CardModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw CacheException(message: 'Failed to read cached cards: $e');
    }
  }
}
