part of 'products_bloc.dart';

enum ProductsStatus {
  initial,
  failure,
  loading,
  getProducts,
  addProduct,
  editProduct,
  deleteProduct,
}

class ProductsState extends Equatable {
  final ProductsStatus status;
  final Failure? failure;
  final List<ProductEntity> products;

  const new({
    this.status = ProductsStatus.initial,
    this.failure,
    this.products = const [],
  });

  @override
  List<Object?> get props => [status, failure, products];

  ProductsState copyWith({
    ProductsStatus? status,
    Failure? failure,
    List<ProductEntity>? products,
  }) {
    return ProductsState(
      status: status ?? this.status,
      failure: failure ?? this.failure,
      products: products ?? this.products,
    );
  }
}
