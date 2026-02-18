import '../entities/trade_entity.dart';
import '../repositories/trade_repository.dart';

class GetTradeStreamUseCase {
  final TradeRepository repository;

  GetTradeStreamUseCase(this.repository);

  Stream<TradeEntity> call() {
    return repository.getLiveTrade();
  }
}
