import 'package:tflite_flutter/tflite_flutter.dart';
import 'dart:typed_data';

class MLService {
  Interpreter? _interpreter;
  bool _loaded = false;

  Future<void> loadModel() async {
    if (_loaded) return;
    try {
      _interpreter = await Interpreter.fromAsset('yield_model.tflite');
      _loaded = true;
    } catch (e) {
      // Model missing or failed to load; will use fallback
      _loaded = false;
      // print(e);
    }
  }

  double predict(List<double> input) {
    if (_loaded && _interpreter != null) {
      final inputTensor = Float32List.fromList(input);
      final output = List.filled(1, 0.0).reshape([1, 1]);
      _interpreter!.run(inputTensor.reshape([1, input.length]), output);
      return (output[0][0] as double);
    } else {
      // Simple fallback linear formula (for demo only):
      // yield = 0.01*rainfall + 0.5*(soilIndex) + 0.02*temperature + 0.003*fertilizer
      final rain = input[0];
      final soil = input[1];
      final temp = input[2];
      final fert = input[3];
      final y = 0.01 * rain + 0.5 * soil + 0.02 * temp + 0.003 * fert;
      return double.parse(y.toStringAsFixed(2));
    }
  }

  void close() {
    _interpreter?.close();
  }
}
