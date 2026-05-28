import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../models/prediction_result.dart';
import '../services/api_service.dart';

enum FoodState { idle, loading, success, error }

class FoodProvider extends ChangeNotifier {
  final ApiService _api = ApiService();

  FoodState _state = FoodState.idle;
  List<PredictionResult> _predictions = [];
  XFile? _selectedImage;
  String _errorMessage = '';

  FoodState get state => _state;
  List<PredictionResult> get predictions => _predictions;
  XFile? get selectedImage => _selectedImage;
  String get errorMessage => _errorMessage;
  bool get isLoading => _state == FoodState.loading;

  void setImage(XFile image) {
    _selectedImage = image;
    _state = FoodState.idle;
    _predictions = [];
    notifyListeners();
  }

  Future<void> predict() async {
    if (_selectedImage == null) return;

    _state = FoodState.loading;
    _errorMessage = '';
    notifyListeners();

    try {
      _predictions = await _api.predictFood(_selectedImage!);
      _state = FoodState.success;
    } catch (e) {
      _state = FoodState.error;
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
    }

    notifyListeners();
  }

  void reset() {
    _state = FoodState.idle;
    _predictions = [];
    _selectedImage = null;
    _errorMessage = '';
    notifyListeners();
  }
}