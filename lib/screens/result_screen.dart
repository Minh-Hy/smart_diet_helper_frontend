import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/food_provider.dart';
import '../widgets/prediction_card.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<FoodProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Kết quả nhận diện'),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            provider.reset();
            Navigator.pop(context);
          },
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (provider.selectedImage != null)
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: kIsWeb
                    ? Image.network(
                        provider.selectedImage!.path,
                        width: double.infinity,
                        height: 220,
                        fit: BoxFit.cover,
                      )
                    : Image.file(
                        File(provider.selectedImage!.path),
                        width: double.infinity,
                        height: 220,
                        fit: BoxFit.cover,
                      ),
              ),
            const SizedBox(height: 20),
            const Text(
              'Dự đoán top 3',
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            ...provider.predictions.asMap().entries.map((entry) {
              return PredictionCard(
                result: entry.value,
                isTop: entry.key == 0,
              );
            }),
          ],
        ),
      ),
    );
  }
}