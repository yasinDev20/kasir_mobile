import 'package:get_it/get_it.dart';
import 'package:kasir_mobile/core/helpers/database.dart';
import 'package:kasir_mobile/features/products/data/datasources/local_datasource.dart';
import 'package:kasir_mobile/features/products/data/repositories/repo_impl.dart';
import 'package:kasir_mobile/features/products/domain/repositories/repo.dart';
import 'package:kasir_mobile/features/products/presentation/bloc/products_bloc.dart';
import 'package:kasir_mobile/features/sales_summary/data/datasources/local_datasource.dart';
import 'package:kasir_mobile/features/sales_summary/data/repositories/repo_impl.dart';
import 'package:kasir_mobile/features/sales_summary/domain/repositories/repo.dart';
import 'package:kasir_mobile/features/sales_summary/presentation/bloc/sales_summary_bloc.dart';
import 'package:sqflite/sqflite.dart';

var sl = GetIt.instance;

Future<void> injectionInit() async {
  final database = await DatabaseHelper.database;
  sl.registerSingleton<Database>(database);

  //Products feature
  sl.registerLazySingleton<ProductLocalDatasource>(
    () => ProductLocalDatasourceImpl(database: sl()),
  );

  sl.registerLazySingleton<ProductRepo>(
    () => ProductRepoImpl(localDataSource: sl()),
  );

  // sl.registerLazySingleton(
  //   () => GetSalesSummary(repo: sl()), //diisi AuthRepositoryImpl
  // );

  sl.registerFactory(() => ProductsBloc(productRepo: sl()));

  //SalesSummary feature
  sl.registerLazySingleton<SalesSummaryLocalDataSource>(
    () => SalesSummaryLocalDataSourceImpl(database: sl()),
  );

  sl.registerLazySingleton<SalesSummaryRepo>(
    () => SalesSummaryRepoImpl(localDataSource: sl()),
  );

  // sl.registerLazySingleton(
  //   () => GetSalesSummary(repo: sl()), //diisi AuthRepositoryImpl
  // );

  sl.registerFactory(() => SalesSummaryBloc(salesSummaryRepo: sl()));
}
