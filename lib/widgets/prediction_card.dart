import 'package:flutter/material.dart';
import '../models/prediction_result.dart';
import 'confidence_bar.dart';

class PredictionCard extends StatelessWidget {
  final PredictionResult result;
  final bool isTop;

  const PredictionCard({
    super.key,
    required this.result,
    this.isTop = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: isTop
            ? Colors.green.shade50
            : Theme.of(context).cardColor,
        border: Border.all(
          color: isTop ? Colors.green.shade300 : Colors.grey.shade200,
          width: isTop ? 1.5 : 0.5,
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Tên món + rank
            Row(
              children: [
                Container(
                  width: 26,
                  height: 26,
                  decoration: BoxDecoration(
                    color: isTop ? Colors.green : Colors.grey.shade400,
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      '#${result.rank}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    result.displayName,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: isTop ? FontWeight.bold : FontWeight.w500,
                    ),
                  ),
                ),
                if (isTop)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: Colors.green,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      'Tốt nhất',
                      style: TextStyle(color: Colors.white, fontSize: 11),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 10),
            // Thanh confidence
            ConfidenceBar(confidence: result.confidence),
            // Dinh dưỡng nếu có
            if (result.nutrition.calories != null) ...[
              const SizedBox(height: 12),
              const Divider(height: 1),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _nutriStat('Calo', '${result.nutrition.calories?.toInt()} kcal'),
                  _nutriStat('Protein', '${result.nutrition.protein?.toStringAsFixed(1)}g'),
                  _nutriStat('Fat', '${result.nutrition.fat?.toStringAsFixed(1)}g'),
                  _nutriStat('Carbs', '${result.nutrition.carbs?.toStringAsFixed(1)}g'),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _nutriStat(String label, String value) {
    return Column(
      children: [
        Text(value,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
        const SizedBox(height: 2),
        Text(label,
            style: const TextStyle(color: Colors.grey, fontSize: 11)),
      ],
    );
  }
}