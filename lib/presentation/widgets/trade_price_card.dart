import 'package:flutter/material.dart';

import '../../core/constants/app_text_styles.dart';
import '../../domain/entities/trade_entity.dart';

class TradePriceCard extends StatelessWidget {
  final TradeEntity trade;

  const TradePriceCard({super.key, required this.trade});

  @override
  Widget build(BuildContext context) {
    final isPositive = trade.percentageChange >= 0;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              '₹ ${trade.price.toStringAsFixed(2)}',
              style: AppTextStyles.price,
            ),
            const SizedBox(height: 8),
            Text(
              '${trade.percentageChange.toStringAsFixed(2)}%',
              style: TextStyle(
                color: isPositive ? Colors.green : Colors.red,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
