import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../viewmodels/trade_view_model.dart';
import '../widgets/top_tabs.dart';
import '../widgets/trade_list_item.dart';

class TradeScreen extends StatelessWidget {
  const TradeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F3FA),
      body: SafeArea(
        child: Column(
          children: [
            const TopTabs(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: const SearchBar(),
            ),
            Expanded(
              child: BlocBuilder<TradeViewModel, TradeState>(
                builder: (context, state) {
                  return ListView.separated(
                    padding: const EdgeInsets.all(12),
                    itemCount: 10,
                    separatorBuilder: (_, __) =>
                    const Divider(height: 24),
                    itemBuilder: (_, index) {
                      return TradeListItem(trade: state.trade);
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
