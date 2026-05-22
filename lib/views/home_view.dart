import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/prediction_controller.dart';
import '../widgets/input_field.dart';
import '../widgets/result_card.dart';

class HomeView extends StatefulWidget {
  const HomeView({Key? key}) : super(key: key);

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final PredictionController controller = Get.find();
  final TextEditingController rainfallCtrl = TextEditingController();
  final TextEditingController tempCtrl = TextEditingController();
  final TextEditingController fertCtrl = TextEditingController();
  String selectedSoil = 'Loamy';
  String selectedCrop = 'Maize';

  final soils = ['Sandy', 'Loamy', 'Clay'];
  final crops = ['Maize', 'Yam', 'Rice'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.black87,
centerTitle: true,
        title: const Text('Crop Yield Predictor',style: TextStyle(fontSize:18,fontWeight: FontWeight.bold,color: Colors.white),),
        actions: [
          IconButton(
            icon: const Icon(Icons.history_sharp,size: 28,color: Colors.white,),
            onPressed: () => Get.toNamed('/history'),
            tooltip: 'Prediction History',
          )
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              const Text('Enter farm parameters', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600,color: Colors.black)),
              const SizedBox(height: 12),
              NumericInputField(controller: rainfallCtrl, label: 'Rainfall (mm/month)', hint: 'e.g., 120'),
              const SizedBox(height: 12),
              NumericInputField(controller: tempCtrl, label: 'Temperature (°C)', hint: 'e.g., 28'),
              const SizedBox(height: 12),
              NumericInputField(controller: fertCtrl, label: 'Fertilizer (kg/ha)', hint: 'e.g., 200'),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      initialValue: selectedSoil,
                      decoration: InputDecoration(labelText: 'Soil Type', border: OutlineInputBorder(borderRadius: BorderRadius.circular(8))),
                      items: soils.map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
                      onChanged: (v) => setState(() => selectedSoil = v!),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      initialValue: selectedCrop,
                      decoration: InputDecoration(labelText: 'Crop', border: OutlineInputBorder(borderRadius: BorderRadius.circular(8))),
                      items: crops.map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
                      onChanged: (v) => setState(() => selectedCrop = v!),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              Obx(() => controller.isLoading.value ? const CircularProgressIndicator() :
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () async {
                          final rainfall = double.tryParse(rainfallCtrl.text) ?? 0.0;
                          final temp = double.tryParse(tempCtrl.text) ?? 0.0;
                          final fert = double.tryParse(fertCtrl.text) ?? 0.0;
                          final soilIndex = controller.soilStringToIndex(selectedSoil);

                          if (rainfall <= 0 || temp <= 0) {
                            Get.snackbar('Invalid Input', 'Please enter valid numeric values for rainfall and temperature', snackPosition: SnackPosition.BOTTOM);
                            return;
                          }

                          await controller.runPrediction(
                            rainfall: rainfall,
                            temperature: temp,
                            fertilizer: fert,
                            soilIndex: soilIndex,
                            cropType: selectedCrop,
                          );
                          rainfallCtrl.clear();
                          tempCtrl.clear();
                          fertCtrl.clear();
                          Get.snackbar('Success', 'Your data is successfully saved', snackPosition: SnackPosition.BOTTOM);
                        },
                        icon: const Icon(Icons.analytics,color: Colors.amber),
                        label: const Text('Predict',style: TextStyle(color: Colors.white),),
                        style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 14),
                        backgroundColor: Colors.black87),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              Obx(() => ResultCard(predictedYield: controller.predictedYield.value)),
            ],
          ),
        ),
      ),
    );
  }
}
