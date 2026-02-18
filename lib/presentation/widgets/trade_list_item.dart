import 'package:assessments/presentation/widgets/price_button.dart';
import 'package:flutter/material.dart';
import '../../domain/entities/trade_entity.dart';
import '../../core/utils/price_formatter.dart';
import 'chart_badge.dart';

class TradeListItem extends StatelessWidget {
  final TradeEntity trade;

  const TradeListItem({super.key, required this.trade});

  @override
  Widget build(BuildContext context) {
    final isNegative = trade.percentageChange < 0;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'HDFC - JULY 25',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 2),
              const Text(
                '31-07-2025',
                style: TextStyle(fontSize: 12, color: Colors.grey),
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  Icon(
                    isNegative
                        ? Icons.trending_down
                        : Icons.trending_up,
                    size: 16,
                    color: isNegative ? Colors.red : Colors.blue,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    PriceFormatter.formatPercentage(
                        trade.percentageChange),
                    style: TextStyle(
                      fontSize: 12,
                      color: isNegative ? Colors.red : Colors.blue,
                    ),
                  ),
                  const SizedBox(width: 8),
                  ChartBadge(),
                ],
              ),
            ],
          ),
        ),

        Row(
          children: [
            PriceButton(
              label: 'Sell',
              value: trade.price - 2,
              color: Colors.red,
            ),
            const SizedBox(width: 8),
            PriceButton(
              label: 'Buy',
              value: trade.price + 2,
              color: Colors.blue,
            ),
          ],
        ),
      ],
    );
  }
}
