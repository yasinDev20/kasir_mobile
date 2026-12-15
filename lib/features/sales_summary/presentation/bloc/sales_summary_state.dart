part of 'sales_summary_bloc.dart';

enum SalesSummaryStatus {
  initial,
  failure,
  loading,
  addTransaction,
  getTransactions,
  cancelTransaction
}

class SalesSummaryState extends Equatable {
  final SalesSummaryStatus status;
  final Failure? failure;
  final List<TransactionEntity> transactions;

  const new({
    this.status = SalesSummaryStatus.initial,
    this.failure,
    this.transactions = const [],
  });

  @override
  List<Object?> get props => [status, failure, transactions];

  SalesSummaryState copyWith({
    SalesSummaryStatus? status,
    Failure? failure,
    List<TransactionEntity>? transactions,
  }) {
    return SalesSummaryState(
      status: status ?? this.status,
      failure: failure ?? this.failure,
      transactions: transactions ?? this.transactions,
    );
  }
}
