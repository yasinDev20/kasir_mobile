import 'dart:io';

import 'package:kasir_mobile/features/products/data/models/product_model.dart';
import 'package:kasir_mobile/features/products/data/models/transaction_model.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

abstract class LocalDatasource {
  Future<String> saveImage(File selectedImage);
  Future<void> deleteImage(String imagePath);
  Future<void> addProduct(ProductModel product);
  Future<void> editProduct(ProductModel product);
  Future<void> deleteProduct(String id);
  Future<ProductModel> getProduct(String id);
  Future<List<ProductModel>> getProducts({
    required int limit,
    required int offset,
  });
  Future<void> addTransaction(TransactionModel transaction);
}

class LocalDatasourceImpl extends LocalDatasource {
  final Database database;

  LocalDatasourceImpl({required this.database});

  @override
  Future<void> deleteImage(String imagePath) async {
    final imageFile = File(imagePath);

    if (await imageFile.exists()) {
      await imageFile.delete();
    }
  }

  @override
  Future<String> saveImage(File selectedImage) async {
    final directory = await getApplicationDocumentsDirectory();

    final imageDirectory = Directory('${directory.path}/products');

    if (!await imageDirectory.exists()) {
      await imageDirectory.create(recursive: true);
    }

    final extension = selectedImage.path.split('.').last;

    final fileName = '${DateTime.now().microsecondsSinceEpoch}.$extension';

    final destination = '${imageDirectory.path}/$fileName';

    final imageFile = await File(selectedImage.path).copy(destination);

    return imageFile.path;
  }

  @override
  Future<void> addProduct(ProductModel product) async {
    await database.insert('products', product.toMap());
  }

  @override
  Future<void> editProduct(ProductModel product) async {
    await database.update(
      'products',
      product.toMap(),
      where: 'id = ?',
      whereArgs: [product.id],
    );
  }

  @override
  Future<void> addTransaction(TransactionModel transaction) async {
    await database.transaction((txn) async {
      // Insert transaksi utama
      await txn.insert('transactions', transaction.toMap());

      // Insert seluruh item transaksi
      for (final item in transaction.transactionItems) {
        await txn.insert('transaction_items', item.toMap());
      }
    });
  }

  @override
  Future<ProductModel> getProduct(String id) async {
    final result = await database.rawQuery(
      'SELECT * FROM products WHERE id = ?',
      [id],
    );
    return ProductModel.fromMap(result.first);
  }

  @override
  Future<List<ProductModel>> getProducts({
    required int limit,
    required int offset,
  }) async {
    final result = await database.rawQuery(
      '''
    SELECT * FROM products
    ORDER BY updated_at DESC, id DESC
    LIMIT ? OFFSET ?
    ''',
      [limit, offset],
    );

    return result.map(ProductModel.fromMap).toList();
  }

  @override
  Future<void> deleteProduct(String id) async {
    await database.rawDelete('DELETE FROM products WHERE id = ?', [id]);
  }
}
