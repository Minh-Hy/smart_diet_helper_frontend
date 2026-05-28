import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class HistoryService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  String get _uid => FirebaseAuth.instance.currentUser!.uid;

  // Lưu bữa ăn sau khi predict
  Future<void> saveMeal({
    required String foodName,
    required double confidence,
    required double calories,
    required double protein,
    required double fat,
    required double carbs,
  }) async {
    final today = _todayKey();
    await _db
        .collection('users')
        .doc(_uid)
        .collection('history')
        .doc(today)
        .collection('meals')
        .add({
      'food_name': foodName,
      'confidence': confidence,
      'calories': calories,
      'protein': protein,
      'fat': fat,
      'carbs': carbs,
      'timestamp': FieldValue.serverTimestamp(),
    });
  }

  // Lấy danh sách bữa ăn theo ngày
  Stream<QuerySnapshot> getMealsOfDay(String dateKey) {
    return _db
        .collection('users')
        .doc(_uid)
        .collection('history')
        .doc(dateKey)
        .collection('meals')
        .orderBy('timestamp', descending: false)
        .snapshots();
  }

  // Lấy tổng dinh dưỡng hôm nay
  Stream<Map<String, double>> getTodayStats() {
    return getMealsOfDay(_todayKey()).map((snapshot) {
      double calories = 0, protein = 0, fat = 0, carbs = 0;
      for (var doc in snapshot.docs) {
        final d = doc.data() as Map<String, dynamic>;
        calories += (d['calories'] ?? 0).toDouble();
        protein  += (d['protein']  ?? 0).toDouble();
        fat      += (d['fat']      ?? 0).toDouble();
        carbs    += (d['carbs']    ?? 0).toDouble();
      }
      return {
        'calories': calories,
        'protein': protein,
        'fat': fat,
        'carbs': carbs,
        'meals': snapshot.docs.length.toDouble(),
      };
    });
  }

  // Lấy 7 ngày gần nhất (cho biểu đồ)
  Future<List<Map<String, dynamic>>> getLast7Days() async {
    final List<Map<String, dynamic>> result = [];
    for (int i = 6; i >= 0; i--) {
      final date = DateTime.now().subtract(Duration(days: i));
      final key = _dateKey(date);
      final snapshot = await _db
          .collection('users')
          .doc(_uid)
          .collection('history')
          .doc(key)
          .collection('meals')
          .get();

      double calories = 0;
      for (var doc in snapshot.docs) {
        calories += (doc.data()['calories'] ?? 0).toDouble();
      }
      result.add({'date': key, 'calories': calories, 'meals': snapshot.docs.length});
    }
    return result;
  }

  String _todayKey() => _dateKey(DateTime.now());

  String _dateKey(DateTime date) =>
      '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
}