part of 'sales_summary_bloc.dart';

abstract class SalesSummaryEvent extends Equatable {
  const SalesSummaryEvent();

  @override
  List<Object> get props => [];
}

class AddTransactionEvent extends SalesSummaryEvent {
  final TransactionEntity transaction;
  const new(this.transaction);

  @override
  List<Object> get props => [transaction];
}

class GetTransactionsEvent extends SalesSummaryEvent {
  final DateTime startDate;
  final DateTime endDate;

  const new({required this.startDate, required this.endDate});

  @override
  List<Object> get props => [startDate, endDate];
}

class CancelTransactionEvent extends SalesSummaryEvent {
  final String transactionId;
  const new({required this.transactionId});

  @override
  List<Object> get props => [transactionId];
}
