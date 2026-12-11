import 'package:kasir_mobile/features/sales_summary/data/models/transaction_item_model.dart';
import 'package:kasir_mobile/features/sales_summary/data/models/transaction_model.dart';
import 'package:sqflite/sqlite_api.dart';

abstract class SalesSummaryLocalDataSource {
  Future<void> addTransaction({
    required TransactionModel transaction,
    required List<TransactionItemModel> transactionItems,
  });

  Future<void> cancelTransaction(String transactionId);

  Future<List<TransactionModel>> getTransactions({
    required DateTime startDate,
    required DateTime endDate,
  });
  Future<List<TransactionItemModel>> getTransactionItems(String transactionId);
}

class SalesSummaryLocalDataSourceImpl extends SalesSummaryLocalDataSource {
  final Database _database;

  new({required this._database});

  @override
  Future<void> addTransaction({
    required TransactionModel transaction,
    required List<TransactionItemModel> transactionItems,
  }) async {
    await _database.transaction((txn) async {
      // Insert transaksi utama
      await txn.insert('transactions', transaction.toMap());

      // Insert seluruh item transaksi
      for (final item in transactionItems) {
        await txn.insert('transaction_items', item.toMap());
      }
    });
  }

  @override
  Future<void> cancelTransaction(String transactionId) async {
    await _database.update(
      'transactions',
      {
        'status': 'cancelled',
        'updated_at': DateTime.now().toUtc().toIso8601String(),
      },
      where: 'id = ?',
      whereArgs: [transactionId],
    );
  }

  @override
  Future<List<TransactionItemModel>> getTransactionItems(
    String transactionId,
  ) async {
    final result = await _database.rawQuery(
      '''
      SELECT * FROM transaction_items
      WHERE transaction_id = ?
      ORDER BY created_at DESC
      ''',
      [transactionId],
    );

    return result.map((e) => TransactionItemModel.fromMap(e)).toList();
  }

  @override
  Future<List<TransactionModel>> getTransactions({
    required DateTime startDate,
    required DateTime endDate,
  }) async {
    final result = await _database.rawQuery(
      '''
      SELECT * FROM transactions
      WHERE created_at BETWEEN ? AND ?
      ORDER BY created_at DESC
      ''',
      [startDate.toUtc().toIso8601String(), endDate.toUtc().toIso8601String()],
    );

    return result.map((e) => TransactionModel.fromMap(e)).toList();
  }
}
