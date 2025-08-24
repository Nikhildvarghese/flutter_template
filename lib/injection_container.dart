import 'package:flutter_template/core/bloc/network_status/network_status_bloc.dart';
import 'package:flutter_template/core/network/network_info.dart';
import 'package:flutter_template/core/network/network_status_service.dart';
import 'package:flutter_template/core/storage/local_storage.dart';
import 'package:flutter_template/core/storage/secure_storage.dart';
import 'package:flutter_template/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:flutter_template/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:flutter_template/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:flutter_template/features/auth/domain/repositories/auth_repository.dart';
import 'package:flutter_template/features/auth/domain/usecases/get_current_user_usecase.dart';
import 'package:flutter_template/features/auth/domain/usecases/login_usecase.dart';
import 'package:flutter_template/features/auth/domain/usecases/logout_usecase.dart';
import 'package:flutter_template/features/auth/domain/usecases/register_usecase.dart';
import 'package:flutter_template/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_template/features/products/data/datasources/product_local_data_source.dart';
import 'package:flutter_template/features/products/data/datasources/product_remote_data_source.dart';
import 'package:flutter_template/features/products/data/models/product_model.dart';
import 'package:flutter_template/features/products/data/repositories/product_repository_impl.dart';
import 'package:flutter_template/features/products/domain/repositories/product_repository.dart';
import 'package:flutter_template/features/products/domain/usecases/get_products_usecase.dart';
import 'package:flutter_template/features/products/presentation/bloc/product_bloc.dart';
import 'package:flutter_template/features/theme/data/theme_repository_impl.dart';
import 'package:flutter_template/features/theme/domain/repositories/theme_repository.dart';
import 'package:flutter_template/features/theme/domain/usecases/get_theme_usecase.dart';
import 'package:flutter_template/features/theme/domain/usecases/set_theme_usecase.dart';
import 'package:flutter_template/features/theme/presentation/cubit/theme_cubit.dart';
import 'package:get_it/get_it.dart';
import 'package:hive/hive.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'core/network/network_client.dart';

final sl = GetIt.instance;

Future<void> init(Box<ProductModel> productBox) async {
  // 1. First register the LocalStorage implementation
  sl.registerLazySingleton<LocalStorage>(() => SecureStorage());

  // 2. Register other core dependencies
  sl.registerLazySingleton<NetworkClient>(
      () => NetworkClient(localStorage: sl<LocalStorage>()));
  sl.registerLazySingleton<NetworkInfo>(() => NetworkInfoImpl(sl()));

  // 3. Register data sources that depend on LocalStorage
  sl.registerLazySingleton<AuthLocalDataSource>(
    () => AuthLocalDataSourceImpl(sl()),
  );
  // Product Local Data Source
  sl.registerLazySingleton<ProductLocalDataSource>(
    () => ProductLocalDataSourceImpl(productBox),
  );

// Network status service
  sl.registerLazySingleton(
    () => NetworkStatusService(
      connectivity: Connectivity(),
      checker: InternetConnectionChecker.createInstance(),
    ),
  );
  // 4. Register other data sources
  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(sl()),
  );
  sl.registerLazySingleton<ProductRemoteDataSource>(
    () => ProductRemoteDataSourceImpl(sl()),
  );

  // 5. Register repositories
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      remoteDataSource: sl(),
      localDataSource: sl(),
      networkInfo: sl(),
    ),
  );
  sl.registerLazySingleton<ProductRepository>(
    () => ProductRepositoryImpl(
      remoteDataSource: sl(),
      localDataSource: sl(),
      networkInfo: sl(),
    ),
  );
  // Register ThemeRepository
  sl.registerLazySingleton<ThemeRepository>(() => ThemeRepositoryImpl());

  // 6. Register use cases
  sl.registerLazySingleton(() => LoginUseCase(sl()));
  sl.registerLazySingleton(() => RegisterUseCase(sl()));
  sl.registerLazySingleton(() => LogoutUseCase(sl()));
  sl.registerLazySingleton(() => GetCurrentUserUseCase(sl()));
  sl.registerLazySingleton(() => GetProductsUseCase(sl()));
  sl.registerLazySingleton(() => GetThemeUseCase(sl()));
  sl.registerLazySingleton(() => SetThemeUseCase(sl()));

  // 7. Register BLoCs
  sl.registerFactory(() => AuthBloc(
        loginUseCase: sl(),
        registerUseCase: sl(),
        logoutUseCase: sl(),
        getCurrentUserUseCase: sl(),
        authRepository: sl(),
      ));
  sl.registerFactory(() => ProductBloc(
        getProductsUseCase: sl(),
      ));
  sl.registerFactory(() => ThemeCubit(
        getThemeUseCase: sl(),
        setThemeUseCase: sl(),
      ));

  // Network status bloc
  sl.registerFactory(() => NetworkStatusBloc(sl()));

  // 8. Register external packages
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton(() => sharedPreferences);
  sl.registerLazySingleton(() => Connectivity());

  // 9. Verify all dependencies are registered
  assert(sl.isRegistered<LocalStorage>(), 'LocalStorage not registered!');
}
