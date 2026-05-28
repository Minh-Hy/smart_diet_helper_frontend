import 'package:flutter/material.dart';
import '../services/history_service.dart';

class StatsScreen extends StatelessWidget {
  const StatsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final svc = HistoryService();

    return Scaffold(
      appBar: AppBar(title: const Text('Thống kê hôm nay'), centerTitle: true),
      body: StreamBuilder<Map<String, double>>(
        stream: svc.getTodayStats(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          final data = snapshot.data ?? {};
          final calories = data['calories'] ?? 0;
          final protein  = data['protein']  ?? 0;
          final fat      = data['fat']      ?? 0;
          final carbs    = data['carbs']    ?? 0;
          final meals    = (data['meals']   ?? 0).toInt();

          return Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                // Calo tổng
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.green.shade50,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.green.shade200),
                  ),
                  child: Column(
                    children: [
                      Text('${calories.toStringAsFixed(0)}',
                        style: const TextStyle(
                          fontSize: 48, fontWeight: FontWeight.bold, color: Colors.green)),
                      const Text('kcal hôm nay',
                        style: TextStyle(fontSize: 16, color: Colors.grey)),
                      const SizedBox(height: 4),
                      Text('$meals bữa ăn',
                        style: const TextStyle(color: Colors.grey)),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                // Macro grid
                Row(
                  children: [
                    _macroCard('Protein', protein, 'g', Colors.blue),
                    const SizedBox(width: 12),
                    _macroCard('Fat', fat, 'g', Colors.orange),
                    const SizedBox(width: 12),
                    _macroCard('Carbs', carbs, 'g', Colors.purple),
                  ],
                ),
                const SizedBox(height: 20),

                // Progress bar calo (goal 2000 kcal)
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text('Mục tiêu 2000 kcal / ngày',
                    style: TextStyle(fontWeight: FontWeight.w500)),
                ),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(
                    value: (calories / 2000).clamp(0.0, 1.0),
                    minHeight: 14,
                    backgroundColor: Colors.grey.shade200,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      calories > 2000 ? Colors.red : Colors.green),
                  ),
                ),
                const SizedBox(height: 6),
                Align(
                  alignment: Alignment.centerRight,
                  child: Text(
                    '${(2000 - calories).clamp(0, 2000).toStringAsFixed(0)} kcal còn lại',
                    style: const TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _macroCard(String label, double value, String unit, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: color.withOpacity(0.08),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Column(
          children: [
            Text('${value.toStringAsFixed(1)}$unit',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: color)),
            const SizedBox(height: 4),
            Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12)),
          ],
        ),
      ),
    );
  }
}