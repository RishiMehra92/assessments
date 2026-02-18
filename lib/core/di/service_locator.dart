import 'package:get_it/get_it.dart';

import '../../data/repositories/trade_repository_impl.dart';
import '../../domain/repositories/trade_repository.dart';
import '../../domain/usecases/get_trade_stream_usecase.dart';
import '../../presentation/viewmodels/trade_view_model.dart';

final getIt = GetIt.instance;

void setupDI() {
  getIt.registerLazySingleton<TradeRepository>(
        () => TradeRepositoryImpl(),
  );

  getIt.registerLazySingleton(
        () => GetTradeStreamUseCase(getIt()),
  );

  getIt.registerFactory(
        () => TradeViewModel(getIt()),
  );
}
