import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/trade_entity.dart';
import '../../domain/usecases/get_trade_stream_usecase.dart';

class TradeState {
  final TradeEntity trade;

  const TradeState({required this.trade});
}

class TradeViewModel extends Cubit<TradeState> {
  final GetTradeStreamUseCase useCase;
  StreamSubscription<TradeEntity>? _subscription;

  TradeViewModel(this.useCase)
      : super(
    const TradeState(
      trade: TradeEntity(price: 1500, percentageChange: 0),
    ),
  ) {
    _subscribeToTrades();
  }

  void _subscribeToTrades() {
    _subscription = useCase().listen((trade) {
      emit(TradeState(trade: trade));
    });
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}
