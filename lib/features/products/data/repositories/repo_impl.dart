import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:kasir_mobile/core/error/failure.dart';
import 'package:kasir_mobile/core/helpers/run_catching.dart';
import 'package:kasir_mobile/features/products/data/datasources/local_datasource.dart';
import 'package:kasir_mobile/features/products/data/models/product_model.dart';
import 'package:kasir_mobile/features/products/domain/entities/product_entity.dart';
import 'package:kasir_mobile/features/products/domain/repositories/repo.dart';
import 'package:uuid/uuid.dart';

class ProductRepoImpl extends ProductRepo {
  final ProductLocalDatasource localDataSource;

  new({required this.localDataSource});

  @override
  Future<Either<Failure, Unit>> addProduct(
    ProductEntity productEntity, {
    required File image,
  }) {
    return runCatching(() async {
      final imagePath = await localDataSource.saveImage(image);
      await localDataSource.addProduct(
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
        imagePath = await localDataSource.saveImage(image);
      } else {
        imagePath = productEntity.imagePath!;
      }
      await localDataSource.editProduct(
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
      await localDataSource.deleteImage(product.imagePath!);
      await localDataSource.deleteProduct(product.id!);
      return unit;
    });
  }


  
  @override
  Future<Either<Failure, List<ProductEntity>>> getProducts({
    required int limit,
    required int offset,
  }) {
    return runCatching(() async {
      final result = await localDataSource.getProducts(
        limit: limit,
        offset: offset,
      );
      return result.map((e) => e.toEntity()).toList();
    });
  }

  
}
