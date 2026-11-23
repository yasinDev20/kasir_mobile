// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:equatable/equatable.dart';

import 'package:kasir_mobile/features/products/domain/entities/transaction_item_entity.dart';

class TransactionEntity extends Equatable {
  final String? id;
  final List<TransactionItemEntity> transactionItems;
  final DateTime createdAt;
  final DateTime updatedAt;

  const new({
    required this.id,
    required this.transactionItems,
    required this.createdAt,
    required this.updatedAt,
  });

  @override
  List<Object?> get props => [id, transactionItems, createdAt, updatedAt];

  

  TransactionEntity copyWith({
    String? id,
    List<TransactionItemEntity>? transactionItems,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return TransactionEntity(
      id: id ?? this.id,
      transactionItems: transactionItems ?? this.transactionItems,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
