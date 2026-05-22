import 'package:flutter/material.dart';

class ResultCard extends StatelessWidget {
  final double predictedYield;
  const ResultCard({Key? key, required this.predictedYield}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.green,
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Predicted Yield', style: TextStyle(fontWeight: FontWeight.bold,color: Colors.white)),
            const SizedBox(height: 8),
            Text('${predictedYield.toStringAsFixed(2)} tons/ha', style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold,color: Colors.white)),
            const SizedBox(height: 8),
            const Text('This estimate is generated offline using local data and a TFLite model.',
            style: TextStyle(fontWeight: FontWeight.bold),),
          ],
        ),
      ),
    );
  }
}
