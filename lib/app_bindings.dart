import 'package:get/get.dart';
import 'services/db_service.dart';
import 'services/ml_service.dart';
import 'controllers/prediction_controller.dart';

class AppBindings {
  Future<void> initServices() async {
    await Get.putAsync<DBService>(() async {
      final db = DBService();
      await db.init();
      return db;
    });

    await Get.putAsync<MLService>(() async {
      final ml = MLService();
      await ml.loadModel();
      return ml;
    });

    Get.put(PredictionController());
  }
}
