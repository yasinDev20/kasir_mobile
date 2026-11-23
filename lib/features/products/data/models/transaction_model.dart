// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:equatable/equatable.dart';

import 'package:kasir_mobile/features/products/data/models/transaction_item_model.dart';
import 'package:kasir_mobile/features/products/domain/entities/transaction_entity.dart';
import 'package:uuid/uuid.dart';

class TransactionModel extends Equatable {
  final String id;
  final List<TransactionItemModel> transactionItems;
  final DateTime createdAt;
  final DateTime updatedAt;

  const new({
    required this.id,
    required this.transactionItems,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  List<Object> get props {
    return [id, transactionItems, createdAt, updatedAt];
  }

  TransactionEntity toEntity() {
    return TransactionEntity(
      id: id,

      transactionItems: transactionItems.map((e) => e.toEntity()).toList(),

      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }

  factory TransactionModel.fromEntity(
    TransactionEntity entity, {
    required String id,
  }) {
    final uuid = Uuid();
    return TransactionModel(
      id: id,
      transactionItems: entity.transactionItems
          .map(
            (e) => TransactionItemModel.fromEntity(
              e,
              id: uuid.v7(),
              transactionId: id,
            ),
          )
          .toList(),
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'transaction_items': transactionItems.map((x) => x.toMap()).toList(),
      'created_at': createdAt.toUtc().toIso8601String(),
      'updated_at': updatedAt.toUtc().toIso8601String(),
    };
  }

  factory TransactionModel.fromMap(Map<String, dynamic> map) {
    return TransactionModel(
      id: map['id'] as String,
      transactionItems: List<TransactionItemModel>.from(
        (map['transaction_items'] as List<int>).map<TransactionItemModel>(
          (x) => TransactionItemModel.fromMap(x as Map<String, dynamic>),
        ),
      ),
      createdAt: DateTime.parse(map['created_at']).toLocal(),
      updatedAt: DateTime.parse(map['updated_at']).toLocal(),
    );
  }

  String toJson() => json.encode(toMap());

  factory TransactionModel.fromJson(String source) =>
      TransactionModel.fromMap(json.decode(source) as Map<String, dynamic>);
}
