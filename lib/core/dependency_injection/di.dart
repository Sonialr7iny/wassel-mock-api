import 'package:get_it/get_it.dart';
import 'package:order_tracker_app/core/networking/dio_client.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../features/order_tracker/data/data_source/order_local_data_source.dart';
import '../../features/order_tracker/data/data_source/order_remote_data_source.dart';
import '../../features/order_tracker/data/repositories/order_repository_impl.dart';
import '../../features/order_tracker/domain/repositories/order_repository.dart';
import '../../features/order_tracker/presentation/logic/order_cubit.dart';

final getIt = GetIt.instance;

Future<void> setupConfigurations() async {
  getIt.registerSingleton<DioClient>(DioClient());
  getIt.registerSingleton<SharedPreferences>(
    await SharedPreferences.getInstance(),
  );
  getIt.registerSingleton<OrderLocalDataSource>(
    OrderLocalDataSource(getIt<SharedPreferences>()),
  );
  getIt.registerSingleton<OrderRemoteDataSource>(
    OrderRemoteDataSource(getIt<DioClient>()),
  );
  getIt.registerSingleton<OrderRepository>(
    OrderRepositoryImpl(
      getIt<OrderLocalDataSource>(),
      getIt<OrderRemoteDataSource>(),
    ),
  );
  getIt.registerFactory<OrderCubit>(() => OrderCubit(getIt<OrderRepository>()));
}
