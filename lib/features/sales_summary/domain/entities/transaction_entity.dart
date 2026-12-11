// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:equatable/equatable.dart';

import 'package:kasir_mobile/features/sales_summary/domain/entities/transaction_item_entity.dart';

enum TransactionStatus { completed, cancelled }

class TransactionEntity extends Equatable {
  final String id;
  final TransactionStatus status;
  final List<TransactionItemEntity> transactionItems;
  final DateTime createdAt;
  final DateTime updatedAt;

  const new({
    required this.id,
    required this.status,
    required this.transactionItems,
    required this.createdAt,
    required this.updatedAt,
  });

  @override
  List<Object?> get props => [
    id,
    status,
    transactionItems,
    createdAt,
    updatedAt,
  ];

  int get totalPrice => transactionItems.fold<int>(
    0,
    (total, item) => total + (item.price * item.quantity),
  );

  int get totalQuantity =>
      transactionItems.fold<int>(0, (total, item) => total + item.quantity);

  TransactionEntity copyWith({
    String? id,
    TransactionStatus? status,
    List<TransactionItemEntity>? transactionItems,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return TransactionEntity(
      id: id ?? this.id,
      status: status ?? this.status,
      transactionItems: transactionItems ?? this.transactionItems,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
