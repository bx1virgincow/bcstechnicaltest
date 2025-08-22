import 'package:dartz/dartz.dart';
import 'package:technical_test/core/results.dart';
import 'package:technical_test/feature/dashboard/data/model/product_model.dart';
import 'package:technical_test/feature/dashboard/data/source/product_remote_source.dart';
import 'package:technical_test/feature/dashboard/domain/repository/product_repository.dart';

class ProductRepositoryIml extends ProductRepository {
  final ProductRemoteSource _remoteSource;
  ProductRepositoryIml(this._remoteSource);
  @override
  Future<Either<Failure, List<ProductModel>>> fetchProduct() async {
    try {
      final results = await _remoteSource.getProducts();
      return Right(results);
    } catch (e) {
      return Left(Failure(errorMessage: e.toString()));
    }
  }
}
