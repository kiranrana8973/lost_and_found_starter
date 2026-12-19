import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:get_it/get_it.dart';
import 'package:lost_and_found_starter/core/api/api_service.dart';
import 'package:lost_and_found_starter/core/hive/hive_service.dart';
import 'package:lost_and_found_starter/core/network/network_info.dart';
import 'package:lost_and_found_starter/core/storage/token_service.dart';
import 'package:lost_and_found_starter/features/auth/data/datasources/auth_datasource.dart';
import 'package:lost_and_found_starter/features/auth/data/datasources/auth_local_datasource.dart';
import 'package:lost_and_found_starter/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:lost_and_found_starter/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:lost_and_found_starter/features/auth/domain/repositories/auth_repository.dart';
import 'package:lost_and_found_starter/features/auth/domain/usecases/login_usecase.dart';
import 'package:lost_and_found_starter/features/auth/domain/usecases/register_usecase.dart';
import 'package:lost_and_found_starter/features/auth/presentation/view_model/auth_viewmodel.dart';
import 'package:lost_and_found_starter/features/batch/data/datasources/batch_datasource.dart';
import 'package:lost_and_found_starter/features/batch/data/datasources/batch_local_datasource.dart';
import 'package:lost_and_found_starter/features/batch/data/datasources/batch_remote_datasource.dart';
import 'package:lost_and_found_starter/features/batch/data/repositories/batch_repository_impl.dart';
import 'package:lost_and_found_starter/features/batch/domain/repositories/batch_repository.dart';
import 'package:lost_and_found_starter/features/batch/domain/usecases/create_batch_usecase.dart';
import 'package:lost_and_found_starter/features/batch/domain/usecases/delete_batch_usecase.dart';
import 'package:lost_and_found_starter/features/batch/domain/usecases/get_all_batches_usecase.dart';
import 'package:lost_and_found_starter/features/batch/domain/usecases/get_batch_by_id_usecase.dart';
import 'package:lost_and_found_starter/features/batch/domain/usecases/update_batch_usecase.dart';
import 'package:lost_and_found_starter/features/batch/presentation/view_model/batch_viewmodel.dart';

final sl = GetIt.instance;

Future<void> initDependencies() async {
  // 1. Open Hive first: the local data sources need the boxes.
  await HiveService().init();

  // Later (API): register Dio, Connectivity and NetworkInfo here.
  sl.registerLazySingleton(() => ApiService());

  sl.registerLazySingleton(() => Connectivity());
  sl.registerLazySingleton<INetworkInfo>(() => NetworkInfo(connectivity: sl()));

  // 2. Features -  because it does real asynchronous work at line 55: await batchLocalDataSource.seedBatches() writes to Hive
  await _initBatch();
  // why not await??
  _initAuth();
}

void _initAuth() {
  sl.registerLazySingleton(() => TokenStorage());

  sl.registerSingleton<IAuthLocalDataSource>(AuthLocalDataSource());

  sl.registerLazySingleton<IAuthRemoteDataSource>(
    () => AuthRemoteDataSource(api: sl(), tokenStorage: sl()),
  );

  sl.registerLazySingleton<IAuthRepository>(
    () => AuthRepositoryImpl(local: sl(), remote: sl(), networkInfo: sl()),
  );

  sl.registerLazySingleton(() => RegisterUsecase(repository: sl()));
  sl.registerLazySingleton(() => LoginUsecase(repository: sl()));

  sl.registerFactory(
    () => AuthViewModel(registerUsecase: sl(), loginUsecase: sl()),
  );
}

Future<void> _initBatch() async {
  // Data source: create it, seed it, then register it.
  final batchLocalDataSource = BatchLocalDataSource();
  await batchLocalDataSource.seedBatches(); // temporary

  // registerSingleton : only one instance is created and shared across the app.
  sl.registerSingleton<IBatchLocalDataSource>(batchLocalDataSource);

  // Remote data source (API)
  sl.registerLazySingleton<IBatchRemoteDataSource>(
    () => BatchRemoteDataSource(api: sl()),
  );

  // Later (API): register IBatchRemoteDataSource here.

  // Repository : registerLazySingleton : only one instance is created and shared across the app, but it's created lazily (when first requested).
  sl.registerLazySingleton<IBatchRepository>(
    () => BatchRepositoryImpl(
      local: sl(),
      remote: sl(),
      networkInfo: sl(),
    ),
  );

  // Usecases
  sl.registerLazySingleton(() => GetAllBatchesUsecase(repository: sl()));
  sl.registerLazySingleton(() => GetBatchByIdUsecase(repository: sl()));
  sl.registerLazySingleton(() => CreateBatchUsecase(repository: sl()));
  sl.registerLazySingleton(() => UpdateBatchUsecase(repository: sl()));
  sl.registerLazySingleton(() => DeleteBatchUsecase(repository: sl()));

  // Bloc: a factory, so each page gets a fresh one
  // registerFactory : a new instance is created each time it's requested.
  sl.registerFactory(
    () => BatchViewModel(
      getAllBatchesUsecase: sl(),
      createBatchUsecase: sl(),
      updateBatchUsecase: sl(),
      deleteBatchUsecase: sl(),
    ),
  );
}
