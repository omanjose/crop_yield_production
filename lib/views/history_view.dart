import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:next/views/splash.dart';
import '../controllers/prediction_controller.dart';
import '../models/prediction_model.dart';

class HistoryView extends StatelessWidget {
  const HistoryView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<PredictionController>();
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: IconButton(onPressed: ()=>Get.back(), icon: Icon(Icons.arrow_back_ios,color: Colors.white),),
        backgroundColor: Colors.black87,
        title: const Text('Prediction History',style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold,
      color: Colors.white),),centerTitle: true,),
      body: Obx(() {
        final list = controller.history;
        if (list.isEmpty) {
          return const Center(child: Text('No predictions yet.'));
        }
        return ListView.separated(
          padding: const EdgeInsets.all(12),
          itemBuilder: (_, i) => _HistoryTile(prediction: list[i]),
          separatorBuilder: (_, __) => const SizedBox(height: 8),
          itemCount: list.length,
        );
      }),
    );
  }
}

class _HistoryTile extends StatelessWidget {
  final Prediction prediction;
  const _HistoryTile({Key? key, required this.prediction}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.teal,
      elevation: 1.2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: ListTile(
        title: Text('${prediction.cropType} — ${prediction.predictedYield.toStringAsFixed(2)} t/ha',style: TextStyle(
          color: Colors.white,fontWeight: FontWeight.w600
        ),),
        subtitle: Text('${prediction.timestamp}\nSoil: ${prediction.soilType} • Rainfall: ${prediction.rainfall}mm',
        style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white),),
        isThreeLine: true,
      ),
      
    );
  }
}
