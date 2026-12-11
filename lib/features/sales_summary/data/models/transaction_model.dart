// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:equatable/equatable.dart';

import 'package:kasir_mobile/features/sales_summary/data/models/transaction_item_model.dart';
import 'package:kasir_mobile/features/sales_summary/domain/entities/transaction_entity.dart';

class TransactionModel extends Equatable {
  final String id;
  final TransactionStatus status;
  final DateTime createdAt;
  final DateTime updatedAt;

  const new({
    required this.id,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  List<Object> get props {
    return [id, status, createdAt, updatedAt];
  }

  TransactionEntity toEntity({
    required List<TransactionItemModel> transactionItems,
  }) {
    return TransactionEntity(
      id: id,
      status: status,
      transactionItems: transactionItems
          .map((item) => item.toEntity())
          .toList(),
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }

  factory TransactionModel.fromEntity(TransactionEntity entity) {
    return TransactionModel(
      id: entity.id,
      status: entity.status,
      createdAt: entity.createdAt,
      updatedAt: entity.updatedAt,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'status': status.name,
      'created_at': createdAt.toUtc().toIso8601String(),
      'updated_at': updatedAt.toUtc().toIso8601String(),
    };
  }

  factory TransactionModel.fromMap(Map<String, dynamic> map) {
    return TransactionModel(
      id: map['id'] as String,
      status: TransactionStatus.values.byName(map['status'] as String),
      createdAt: DateTime.parse(map['created_at']).toLocal(),
      updatedAt: DateTime.parse(map['updated_at']).toLocal(),
    );
  }

  String toJson() => json.encode(toMap());

  factory TransactionModel.fromJson(String source) =>
      TransactionModel.fromMap(json.decode(source) as Map<String, dynamic>);
}
