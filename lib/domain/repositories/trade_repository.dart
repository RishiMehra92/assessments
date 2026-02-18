import '../entities/trade_entity.dart';

abstract class TradeRepository {
  Stream<TradeEntity> getLiveTrade();
}
