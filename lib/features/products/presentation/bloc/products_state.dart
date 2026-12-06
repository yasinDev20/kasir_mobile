part of 'products_bloc.dart';

enum ProductsStatus {
  initial,
  failure,
  loading,
  getProducts,
  addProduct,
  editProduct,
  deleteProduct,
  addTransaction
}

class ProductsState extends Equatable {
  final ProductsStatus status;
  final Failure? failure;
  final List<ProductEntity> products;
  final bool hasMore;
  final int offset;

  const new({
    this.status = ProductsStatus.initial,
    this.failure,
    this.products = const [],
    this.hasMore = true,
    this.offset = 0,
  });

  @override
  List<Object?> get props {
    return [status, failure, products, hasMore, offset];
  }

  ProductsState copyWith({
    ProductsStatus? status,
    Failure? failure,
    List<ProductEntity>? products,
    bool? hasMore,
    int? offset,
  }) {
    return ProductsState(
      status: status ?? this.status,
      failure: failure ?? this.failure,
      products: products ?? this.products,
      hasMore: hasMore ?? this.hasMore,
      offset: offset ?? this.offset,
    );
  }
}
