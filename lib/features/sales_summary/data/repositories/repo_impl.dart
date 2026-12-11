import 'package:dartz/dartz.dart';
import 'package:kasir_mobile/core/error/failure.dart';
import 'package:kasir_mobile/core/helpers/run_catching.dart';
import 'package:kasir_mobile/features/sales_summary/data/models/transaction_item_model.dart';
import 'package:kasir_mobile/features/sales_summary/data/models/transaction_model.dart';
import 'package:kasir_mobile/features/sales_summary/domain/entities/transaction_entity.dart';
import 'package:kasir_mobile/features/sales_summary/data/datasources/local_datasource.dart';
import 'package:kasir_mobile/features/sales_summary/domain/repositories/repo.dart';

class SalesSummaryRepoImpl extends SalesSummaryRepo {
  final SalesSummaryLocalDataSource _localDataSource;

  new({required this._localDataSource});
  @override
  Future<Either<Failure, List<TransactionEntity>>> getTransactions({
    required DateTime startDate,
    required DateTime endDate,
  }) {
    return runCatching(() async {
      final transactionResults = await _localDataSource.getTransactions(
        startDate: startDate,
        endDate: endDate,
      );

      final transactionEntities = await Future.wait(
        transactionResults.map((transaction) async {
          final transactionItems = await _localDataSource.getTransactionItems(
            transaction.id,
          );

          return transaction.toEntity(transactionItems: transactionItems);
        }),
      );

      return transactionEntities;
    });
  }

  @override
  Future<Either<Failure, Unit>> addTransaction(
    TransactionEntity transactionEntity,
  ) async {
    final transactionModel = TransactionModel.fromEntity(transactionEntity);

    final transactionItemModels = transactionEntity.transactionItems
        .map((e) => TransactionItemModel.fromEntity(e))
        .toList();

    return runCatching(() async {
      await _localDataSource.addTransaction(
        transaction: transactionModel,
        transactionItems: transactionItemModels,
      );

      return unit;
    });
  }

  @override
  Future<Either<Failure, Unit>> cancelTransaction(String transactionId) async {
    return runCatching(() async {
      await _localDataSource.cancelTransaction(transactionId);
      return unit;
    });
  }
}
