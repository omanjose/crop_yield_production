import 'package:get/get.dart';
import 'package:intl/intl.dart';
import '../services/ml_service.dart';
import '../services/db_service.dart';
import '../models/prediction_model.dart';

class PredictionController extends GetxController {
  final MLService _ml = Get.find<MLService>();
  final DBService _db = Get.find<DBService>();

  var isLoading = false.obs;
  var predictedYield = 0.0.obs;
  var history = <Prediction>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadHistory();
  }

  Future<void> runPrediction({
    required double rainfall,
    required double temperature,
    required double fertilizer,
    required int soilIndex,
    required String cropType,
  }) async {
    try {
      isLoading.value = true;
      final input = [
        rainfall,
        soilIndex.toDouble(),
        temperature,
        fertilizer
      ];
      final yHat = _ml.predict(input);
      predictedYield.value = yHat;

      final timestamp = DateFormat('yyyy-MM-dd HH:mm').format(DateTime.now());
      final pred = Prediction(
        soilType: soilIndexToString(soilIndex),
        rainfall: rainfall,
        temperature: temperature,
        fertilizer: fertilizer,
        cropType: cropType,
        predictedYield: yHat,
        timestamp: timestamp,
      );
      await _db.insertPrediction(pred);
      await loadHistory();
    } catch (e) {
      rethrow;
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> loadHistory() async {
    final list = await _db.getAll();
    history.assignAll(list);
  }

  String soilIndexToString(int index) {
    switch (index) {
      case 0:
        return 'Sandy';
      case 1:
        return 'Loamy';
      case 2:
        return 'Clay';
      default:
        return 'Unknown';
    }
  }

  int soilStringToIndex(String s) {
    if (s == 'Sandy') return 0;
    if (s == 'Loamy') return 1;
    return 2;
  }
}
