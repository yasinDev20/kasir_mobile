import 'package:dartz/dartz.dart';
import 'package:kasir_mobile/core/error/failure.dart';
import 'package:kasir_mobile/features/sales_summary/domain/entities/transaction_entity.dart';

abstract class SalesSummaryRepo {
  Future<Either<Failure, List<TransactionEntity>>> getTransactions({
    required DateTime startDate,
    required DateTime endDate,
  });
  Future<Either<Failure, Unit>> addTransaction(
    TransactionEntity transactionEntity,
  );
  Future<Either<Failure, Unit>> cancelTransaction(String transactionId);
}
