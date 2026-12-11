import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:kasir_mobile/core/error/failure.dart';
import 'package:kasir_mobile/features/products/domain/entities/product_entity.dart';

abstract class ProductRepo {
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
