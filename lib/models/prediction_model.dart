class Prediction {
  final int? id;
  final String soilType;
  final double rainfall;
  final double temperature;
  final double fertilizer;
  final String cropType;
  final double predictedYield;
  final String timestamp;

  Prediction({
    this.id,
    required this.soilType,
    required this.rainfall,
    required this.temperature,
    required this.fertilizer,
    required this.cropType,
    required this.predictedYield,
    required this.timestamp,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'soilType': soilType,
      'rainfall': rainfall,
      'temperature': temperature,
      'fertilizer': fertilizer,
      'cropType': cropType,
      'predictedYield': predictedYield,
      'timestamp': timestamp,
    };
  }

  factory Prediction.fromMap(Map<String, dynamic> map) {
    return Prediction(
      id: map['id'] as int?,
      soilType: map['soilType'] as String,
      rainfall: (map['rainfall'] as num).toDouble(),
      temperature: (map['temperature'] as num).toDouble(),
      fertilizer: (map['fertilizer'] as num).toDouble(),
      cropType: map['cropType'] as String,
      predictedYield: (map['predictedYield'] as num).toDouble(),
      timestamp: map['timestamp'] as String,
    );
  }
}
