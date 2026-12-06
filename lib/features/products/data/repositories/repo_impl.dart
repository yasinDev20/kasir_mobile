import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:kasir_mobile/core/error/failure.dart';
import 'package:kasir_mobile/core/helpers/run_catching.dart';
import 'package:kasir_mobile/features/products/data/datasources/local_datasource.dart';
import 'package:kasir_mobile/features/products/data/models/product_model.dart';
import 'package:kasir_mobile/features/products/data/models/transaction_model.dart';
import 'package:kasir_mobile/features/products/domain/entities/product_entity.dart';
import 'package:kasir_mobile/features/products/domain/entities/transaction_entity.dart';
import 'package:kasir_mobile/features/products/domain/repositories/repo.dart';
import 'package:uuid/uuid.dart';

class ProductRepoImpl extends ProductRepo {
  final LocalDatasource localDatasource;

  new({required this.localDatasource});

  @override
  Future<Either<Failure, Unit>> addProduct(
    ProductEntity productEntity, {
    required File image,
  }) {
    return runCatching(() async {
      final imagePath = await localDatasource.saveImage(image);
      await localDatasource.addProduct(
        ProductModel.fromEntity(
          imagePath: imagePath,
          productEntity,
          id: Uuid().v7(),
        ),
      );
      return unit;
    });
  }

  @override
  Future<Either<Failure, Unit>> editProduct(
    ProductEntity productEntity, {
    required File? image,
  }) {
    return runCatching(() async {
      String imagePath;
      if (image != null) {
        imagePath = await localDatasource.saveImage(image);
      } else {
        imagePath = productEntity.imagePath!;
      }
      await localDatasource.editProduct(
        ProductModel.fromEntity(
          imagePath: imagePath,
          productEntity,
          id: productEntity.id!,
        ),
      );
      return unit;
    });
  }

  @override
  Future<Either<Failure, Unit>> deleteProduct(ProductEntity product) {
    return runCatching(() async {
      await localDatasource.deleteImage(product.imagePath!);
      await localDatasource.deleteProduct(product.id!);
      return unit;
    });
  }

  @override
  Future<Either<Failure, Unit>> addTransaction(
    TransactionEntity transactionEntity,
  ) async {
    final uuid = Uuid();
    final transactionId = uuid.v7();

    final model = TransactionModel.fromEntity(
      transactionEntity,
      id: transactionId,
    );

    return runCatching(() async {
      await localDatasource.addTransaction(model);

      return unit;
    });
  }

  @override
  Future<Either<Failure, Unit>> deleteTransaction(String id) {
    // TODO: implement deleteTransaction
    throw UnimplementedError();
  }

  @override
  Future<Either<Failure, Unit>> editTransaction(
    TransactionEntity transactionEntity,
  ) {
    // TODO: implement editTransaction
    throw UnimplementedError();
  }

  @override
  Future<Either<Failure, ProductEntity>> getProduct(String id) {
    // TODO: implement getProduct
    throw UnimplementedError();
  }

  @override
  Future<Either<Failure, List<ProductEntity>>> getProducts({
    required int limit,
    required int offset,
  }) {
    return runCatching(() async {
      final result = await localDatasource.getProducts(
        limit: limit,
        offset: offset,
      );
      return result.map((e) => e.toEntity()).toList();
    });
  }

  @override
  Future<Either<Failure, Unit>> getTransactions({
    required DateTime startDate,
    required DateTime endDate,
  }) {
    // TODO: implement getTransactions
    throw UnimplementedError();
  }
}
