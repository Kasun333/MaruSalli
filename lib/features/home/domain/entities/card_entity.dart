import 'package:equatable/equatable.dart';

/// A virtual card entity — pure Dart, no Flutter dependencies.
class CardEntity extends Equatable {
  final String id;
  final String label;
  final double balance;
  final String currency;
  final String? colorHex;

  const CardEntity({
    required this.id,
    required this.label,
    required this.balance,
    required this.currency,
    this.colorHex,
  });

  @override
  List<Object?> get props => [id, label, balance, currency, colorHex];
}
