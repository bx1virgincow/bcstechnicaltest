import 'package:get_it/get_it.dart';
import 'package:technical_test/feature/dashboard/data/repository/product_repository.dart';
import 'package:technical_test/feature/dashboard/data/source/product_remote_source.dart';
import 'package:technical_test/feature/dashboard/domain/repository/product_repository.dart';
import 'package:technical_test/feature/dashboard/views/bloc/product_bloc.dart';

final GetIt sl = GetIt.instance;

void initDependency() async {
  sl
    ..registerLazySingleton<ProductRemoteSource>(
      () => ProductRemoteSourceImpl(),
    )
    ..registerLazySingleton<ProductRepository>(
      () => ProductRepositoryIml(sl()),
    );

  sl.registerFactory<ProductBloc>(() => ProductBloc(sl()));
}
