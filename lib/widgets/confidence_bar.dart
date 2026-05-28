import 'package:flutter/material.dart';

class ConfidenceBar extends StatelessWidget {
  final double confidence; // 0.0 → 100.0

  const ConfidenceBar({super.key, required this.confidence});

  Color _barColor() {
    if (confidence >= 70) return Colors.green;
    if (confidence >= 40) return Colors.orange;
    return Colors.red;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          '${confidence.toStringAsFixed(1)}%',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: _barColor(),
            fontSize: 13,
          ),
        ),
        const SizedBox(height: 4),
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(
            value: confidence / 100,
            minHeight: 6,
            backgroundColor: Colors.grey.shade200,
            valueColor: AlwaysStoppedAnimation<Color>(_barColor()),
          ),
        ),
      ],
    );
  }
}