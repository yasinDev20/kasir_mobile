part of 'products_bloc.dart';

abstract class ProductsEvent extends Equatable {
  const ProductsEvent();

  @override
  List<Object> get props => [];
}

class AddTransactionEvent extends ProductsEvent {
  final TransactionEntity transaction;
  const new(this.transaction);

  @override
  List<Object> get props => [transaction];
}

class GetSalesSummaryEvent extends ProductsEvent {
  final String id;
  const new(this.id);

  @override
  List<Object> get props => [id];
}

class GetProductsEvent extends ProductsEvent {
  const new();
}

class AddProductEvent extends ProductsEvent {
  final ProductEntity product;
  final File image;

  const new({required this.product, required this.image});

  @override
  List<Object> get props => [product];
}

class EditProductEvent extends ProductsEvent {
  final ProductEntity product;
   final File? image;
  const new({required this.product, required this.image});

  @override
  List<Object> get props => [product];
}

class DeleteProductEvent extends ProductsEvent {
  final ProductEntity product;
  const new(this.product);

  @override
  List<Object> get props => [product];
}
