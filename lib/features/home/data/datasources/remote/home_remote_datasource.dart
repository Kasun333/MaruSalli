import 'package:dio/dio.dart';
import '../../../../../core/constants/api_constants.dart';
import '../../../../../core/errors/exceptions.dart';
import '../../models/card_model.dart';

abstract interface class HomeRemoteDataSource {
  Future<List<CardModel>> getCards();
  Future<CardModel> addCard({
    required String label,
    required String currency,
    String? colorHex,
  });
  Future<void> deleteCard(String id);
}

class HomeRemoteDataSourceImpl implements HomeRemoteDataSource {
  final Dio _dio;
  const HomeRemoteDataSourceImpl(this._dio);

  @override
  Future<List<CardModel>> getCards() async {
    try {
      final response = await _dio.get(ApiConstants.cardsEndpoint);
      final list = response.data as List<dynamic>;
      return list
          .map((e) => CardModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      throw ServerException(
        message: (e.response?.data as Map?)?['message'] as String? ??
            'Failed to fetch cards',
        statusCode: e.response?.statusCode ?? 500,
      );
    }
  }

  @override
  Future<CardModel> addCard({
    required String label,
    required String currency,
    String? colorHex,
  }) async {
    try {
      final response = await _dio.post(
        ApiConstants.cardsEndpoint,
        data: {
          'label':    label,
          'currency': currency,
          if (colorHex != null) 'color_hex': colorHex,
        },
      );
      return CardModel.fromJson(response.data as Map<String, dynamic>);
    } on DioException catch (e) {
      throw ServerException(
        message: (e.response?.data as Map?)?['message'] as String? ??
            'Failed to add card',
        statusCode: e.response?.statusCode ?? 500,
      );
    }
  }

  @override
  Future<void> deleteCard(String id) async {
    try {
      await _dio.delete('${ApiConstants.cardsEndpoint}/$id');
    } on DioException catch (e) {
      throw ServerException(
        message: (e.response?.data as Map?)?['message'] as String? ??
            'Failed to delete card',
        statusCode: e.response?.statusCode ?? 500,
      );
    }
  }
}
