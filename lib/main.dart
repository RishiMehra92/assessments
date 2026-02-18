import 'package:assessments/presentation/viewmodels/trade_view_model.dart';
import 'package:assessments/presentation/views/trade_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/di/service_locator.dart';

void main() {
  setupDI();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(

      create: (_) => getIt<TradeViewModel>(),
      child: const MaterialApp(
        home: TradeScreen(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
