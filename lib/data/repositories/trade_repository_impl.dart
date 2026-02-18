import 'dart:async';
import 'dart:math';

import '../../domain/entities/trade_entity.dart';
import '../../domain/repositories/trade_repository.dart';

class TradeRepositoryImpl implements TradeRepository {
  final _controller = StreamController<TradeEntity>();
  double _currentPrice = 1500;

  TradeRepositoryImpl() {
    _startPriceSimulation();
  }

  void _startPriceSimulation() {
    Timer.periodic(const Duration(seconds: 2), (_) {
      final random = Random();
      final change = (random.nextDouble() * 2 - 1) * 0.5;

      final newPrice = _currentPrice + (_currentPrice * change / 100);

      _controller.add(
        TradeEntity(
          price: newPrice,
          percentageChange: change,
        ),
      );

      _currentPrice = newPrice;
    });
  }

  @override
  Stream<TradeEntity> getLiveTrade() {
    return _controller.stream;
  }
}
