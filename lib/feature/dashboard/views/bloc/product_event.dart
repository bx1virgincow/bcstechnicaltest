part of 'product_bloc.dart';

sealed class ProductEvent extends Equatable {}

class GetProductEvents extends ProductEvent {
  @override
  List<Object?> get props => [];
}
