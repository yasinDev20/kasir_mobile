import 'package:dartz/dartz.dart';
import 'package:kasir_mobile/core/error/failure.dart';
import 'package:kasir_mobile/features/sales_summary/domain/entities/transaction_entity.dart';
import 'package:kasir_mobile/features/sales_summary/domain/repositories/repo.dart';

class GetSalesSummary {
  final SalesSummaryRepo _repo;

  new({required this._repo});

  Future<Either<Failure, List<TransactionEntity>>> call({
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    return await _repo.getTransactions(startDate: startDate, endDate: endDate);
  }
}
