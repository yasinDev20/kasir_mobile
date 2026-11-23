import 'dart:io';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:kasir_mobile/core/error/failure.dart';
import 'package:kasir_mobile/features/products/domain/entities/product_entity.dart';
import 'package:kasir_mobile/features/products/domain/entities/transaction_entity.dart';
import 'package:kasir_mobile/features/products/domain/repositories/repo.dart';

part 'products_event.dart';
part 'products_state.dart';

class ProductsBloc extends Bloc<ProductsEvent, ProductsState> {
  late final ProductRepo _productRepo;
  ProductsBloc({required ProductRepo productRepo}) : super(ProductsState()) {
    _productRepo = productRepo;
    on<GetProductsEvent>((event, emit) async {
      final result = await _productRepo.getProducts();

      result.fold(
        (l) => emit(state.copyWith(failure: l, status: ProductsStatus.failure)),
        (r) => emit(
          state.copyWith(status: ProductsStatus.getProducts, products: r),
        ),
      );
    });

    on<AddProductEvent>((event, emit) async {
      emit(state.copyWith(status: ProductsStatus.loading));
      final result = await _productRepo.addProduct(
        event.product,
        image: event.image,
      );

      result.fold(
        (l) => emit(state.copyWith(failure: l, status: ProductsStatus.failure)),
        (r) => emit(state.copyWith(status: ProductsStatus.addProduct)),
      );
    });

    on<EditProductEvent>((event, emit) async {
      emit(state.copyWith(status: ProductsStatus.loading));
      final result = await _productRepo.editProduct(
        event.product,
        image: event.image,
      );

      result.fold(
        (l) => emit(state.copyWith(failure: l, status: ProductsStatus.failure)),
        (r) => emit(state.copyWith(status: ProductsStatus.editProduct)),
      );
    });
  }
}
