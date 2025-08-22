import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:technical_test/feature/dashboard/domain/entity/product_entity.dart';
import 'package:technical_test/feature/dashboard/domain/repository/product_repository.dart';

part 'product_event.dart';
part 'product_state.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  final ProductRepository _repository;
  ProductBloc(this._repository) : super(ProductState()) {
    on<GetProductEvents>(_onGetProductEvent);
  }

  FutureOr<void> _onGetProductEvent(
    GetProductEvents event,
    Emitter<ProductState> emit,
  ) async {
    emit(state.copyWith(status: Status.loading));
    final results = await _repository.fetchProduct();
    return results.fold(
      (failure) {
        emit(
          state.copyWith(status: Status.failure, message: failure.errorMessage),
        );
      },
      (data) {
        final newData = data.map((res) => ProductEntity.fromJson(res)).toList();
        emit(state.copyWith(status: Status.success, products: newData));
      },
    );
  }
}
