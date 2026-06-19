class ClassificationData {

  String currentColor;

  int redCount;
  int blueCount;
  int greenCount;
  int otherCount;

  bool sensorActive;
  bool servoActive;

  ClassificationData({
    required this.currentColor,
    required this.redCount,
    required this.blueCount,
    required this.greenCount,
    required this.otherCount,
    required this.sensorActive,
    required this.servoActive,
  });
}