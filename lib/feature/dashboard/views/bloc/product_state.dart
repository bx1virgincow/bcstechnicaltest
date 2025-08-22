part of 'product_bloc.dart';

enum Status { initial, loading, success, failure }

class ProductState extends Equatable {
  final List<ProductEntity> products;
  final String message;
  final Status status;

  const ProductState({
    this.products = const [],
    this.message = '',
    this.status = Status.initial,
  });

  ProductState copyWith({
    List<ProductEntity>? products,
    String? message,
    Status? status,
  }) {
    return ProductState(
      products: products ?? this.products,
      message: message ?? this.message,
      status: status ?? this.status,
    );
  }

  @override
  List<Object?> get props => [products, message, status];
}
