import 'package:dartz/dartz.dart';
import 'package:technical_test/core/results.dart';
import 'package:technical_test/feature/dashboard/data/model/product_model.dart';

abstract class ProductRepository {
  Future<Either<Failure, List<ProductModel>>> fetchProduct();
}
