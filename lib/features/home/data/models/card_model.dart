import '../../domain/entities/card_entity.dart';

class CardModel {
  final String id;
  final String label;
  final double balance;
  final String currency;
  final String? colorHex;

  const CardModel({
    required this.id,
    required this.label,
    required this.balance,
    required this.currency,
    this.colorHex,
  });

  factory CardModel.fromJson(Map<String, dynamic> json) => CardModel(
        id:       json['id']       as String,
        label:    json['label']    as String,
        balance:  (json['balance'] as num).toDouble(),
        currency: json['currency'] as String,
        colorHex: json['color_hex'] as String?,
      );

  Map<String, dynamic> toJson() => {
        'id':        id,
        'label':     label,
        'balance':   balance,
        'currency':  currency,
        'color_hex': colorHex,
      };

  CardEntity toEntity() => CardEntity(
        id:       id,
        label:    label,
        balance:  balance,
        currency: currency,
        colorHex: colorHex,
      );
}
