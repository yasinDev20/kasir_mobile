// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:equatable/equatable.dart';

import 'package:kasir_mobile/features/products/domain/entities/transaction_item_entity.dart';

class TransactionItemModel extends Equatable {
  final String id;
  final String transactionId;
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

  TransactionItemEntity toEntity() {
    return TransactionItemEntity(
      id: id,
      transactionId: transactionId,
      productId: productId,
      productName: productName,
      quantity: quantity,
      price: price,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }

  factory TransactionItemModel.fromEntity(
    TransactionItemEntity entity, {
    required String id,
    required String transactionId,
  }) {
    return TransactionItemModel(
      id: id,
      transactionId: transactionId,
      productId: entity.productId,
      productName: entity.productName,
      quantity: entity.quantity,
      price: entity.price,
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
     'id': id,
      'transaction_id': transactionId,
      'product_id': productId,
      'product_name': productName,
      'quantity': quantity,
      'price': price,
      'created_at': createdAt.toUtc().toIso8601String(),
      'updated_at': updatedAt.toUtc().toIso8601String(),
    };
  }

  factory TransactionItemModel.fromMap(Map<String, dynamic> map) {
    return TransactionItemModel(
      id: map['id'] as String,
      transactionId: map['transactionId'] as String,
      productId: map['productId'] as String,
      productName: map['productName'] as String,
      quantity: map['quantity'] as int,
      price: map['price'] as int,
      createdAt: DateTime.parse(map['createdAt'] as String).toLocal(),
      updatedAt: DateTime.parse(map['updatedAt'] as String).toLocal(),
    );
  }

  String toJson() => json.encode(toMap());

  factory TransactionItemModel.fromJson(String source) =>
      TransactionItemModel.fromMap(json.decode(source) as Map<String, dynamic>);
}
