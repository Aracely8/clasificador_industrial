import '../models/classification_data.dart';

class MockDataService {

  static ClassificationData getData() {

    return ClassificationData(
      currentColor: "ROJO",

      redCount: 25,
      blueCount: 18,
      greenCount: 30,
      otherCount: 12,

      sensorActive: true,
      servoActive: true,
    );
  }
}