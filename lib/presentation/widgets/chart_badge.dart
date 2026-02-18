import 'package:flutter/material.dart';

class ChartBadge extends StatelessWidget {
  const ChartBadge({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: Colors.green),
      ),
      child: const Text(
        'Chart',
        style: TextStyle(fontSize: 10, color: Colors.green),
      ),
    );
  }
}
