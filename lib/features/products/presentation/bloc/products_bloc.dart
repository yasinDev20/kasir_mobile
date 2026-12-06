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
      if (state.status == ProductsStatus.loading || !state.hasMore) return;
      emit(state.copyWith(status: ProductsStatus.loading));

      const limit = 10;

      final result = await _productRepo.getProducts(
        limit: limit,
        offset: state.offset,
      );

      result.fold(
        (l) => emit(state.copyWith(failure: l, status: ProductsStatus.failure)),
        (newProducts) {
          emit(
            state.copyWith(
              products: [...state.products, ...newProducts],
              offset: state.offset + newProducts.length,
              // isLoading: false,
              status: ProductsStatus.getProducts,
              hasMore: newProducts.length == limit,
            ),
          );
        },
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
        (r) {
          emit(
            state.copyWith(
              status: ProductsStatus.addProduct,
              products: [],
              offset: 0,
              hasMore: true,
            ),
          );
          add(GetProductsEvent());
        },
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
        (r) {
          emit(
            state.copyWith(
              status: ProductsStatus.editProduct,
              products: [],
              offset: 0,
              hasMore: true,
            ),
          );
          add(GetProductsEvent());
        },
      );
    });

    on<DeleteProductEvent>((event, emit) async {
      emit(state.copyWith(status: ProductsStatus.loading));
      final result = await _productRepo.deleteProduct(event.product);

      result.fold(
        (l) => emit(
          state.copyWith(
            failure: l,
            status: ProductsStatus.failure,
            products: [],
            offset: 0,
            hasMore: true,
          ),
        ),
        (r) {
          emit(
            state.copyWith(
              status: ProductsStatus.deleteProduct,
              products: [],
              offset: 0,
              hasMore: true,
            ),
          );
          add(GetProductsEvent());
        },
      );
    });

    on<AddTransactionEvent>((event, emit) async {
      emit(state.copyWith(status: ProductsStatus.loading));

      final result = await _productRepo.addTransaction(event.transaction);

      result.fold(
        (l) => emit(state.copyWith(status: ProductsStatus.failure, failure: l)),
        (r) => emit(state.copyWith(status: ProductsStatus.addTransaction)),
      );
    });
  }
}
