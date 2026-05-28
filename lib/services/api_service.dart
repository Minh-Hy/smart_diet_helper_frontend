import 'package:http/http.dart' as http;
import 'dart:convert';
import 'dart:typed_data';
import 'package:image_picker/image_picker.dart';
import '../models/prediction_result.dart';

class ApiService {
  static const String _baseUrl = 'http://192.168.0.104:8000';

  Future<List<PredictionResult>> predictFood(XFile imageFile) async {
    final uri = Uri.parse('$_baseUrl/api/predict');

    final Uint8List bytes = await imageFile.readAsBytes();
    final String filename = imageFile.name;

    final request = http.MultipartRequest('POST', uri)
      ..files.add(http.MultipartFile.fromBytes(
        'file',
        bytes,
        filename: filename,
      ));

    final streamedResponse = await request.send().timeout(
      const Duration(seconds: 60),
      onTimeout: () => throw Exception('Request timeout — server không phản hồi'),
    );

    final response = await http.Response.fromStream(streamedResponse);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final List predictions = data['predictions'];
      return predictions.map((p) => PredictionResult.fromJson(p)).toList();
    } else {
      final error = jsonDecode(response.body);
      throw Exception(error['detail'] ?? 'Lỗi server: ${response.statusCode}');
    }
  }
}