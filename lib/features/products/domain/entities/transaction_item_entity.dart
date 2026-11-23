// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:equatable/equatable.dart';

class TransactionItemEntity extends Equatable {
  final String? id;
  final String? transactionId;
  final String productId;
  final String productName;
  final int quantity;
  final int price;
  final DateTime createdAt;
  final DateTime updatedAt;

  const new({
    required this.id,
    required this.transactionId,
    required this.productId,
    required this.productName,
    required this.quantity,
    required this.price,
    required this.createdAt,
    required this.updatedAt,
  });

  @override
  List<Object?> get props {
    return [
      id,
      transactionId,
      productId,
      productName,
      quantity,
      price,
      createdAt,
      updatedAt,
    ];
  }

  TransactionItemEntity copyWith({
    String? id,
    String? transactionId,
    String? productId,
    String? productName,
    int? quantity,
    int? price,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return TransactionItemEntity(
      id: id ?? this.id,
      transactionId: transactionId ?? this.transactionId,
      productId: productId ?? this.productId,
      productName: productName ?? this.productName,
      quantity: quantity ?? this.quantity,
      price: price ?? this.price,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
