import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:kasir_mobile/core/error/failure.dart';
import 'package:kasir_mobile/features/products/domain/entities/product_entity.dart';
import 'package:kasir_mobile/features/products/domain/entities/transaction_entity.dart';

abstract class ProductRepo {
  Future<Either<Failure, Unit>> getTransactions({
    required DateTime startDate,
    required DateTime endDate,
  });
  Future<Either<Failure, Unit>> addTransaction(
    TransactionEntity transactionEntity,
  );
  Future<Either<Failure, Unit>> editTransaction(
    TransactionEntity transactionEntity,
  );
  Future<Either<Failure, Unit>> deleteTransaction(String id);

  Future<Either<Failure, ProductEntity>> getProduct(String id);
  Future<Either<Failure, List<ProductEntity>>> getProducts({
    required int limit,
    required int offset,
  });
  Future<Either<Failure, Unit>> addProduct(
    ProductEntity productEntity, {
    required File image,
  });
  Future<Either<Failure, Unit>> editProduct(
    ProductEntity productEntity, {
    required File? image,
  });
  Future<Either<Failure, Unit>> deleteProduct(ProductEntity product);
}
