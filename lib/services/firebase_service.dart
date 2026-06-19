import 'package:cloud_firestore/cloud_firestore.dart';
import 'dart:math';

class FirebaseService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<void> addClassification() async {
    final random = Random();

    final colors = [
      {
        'color': 'ROJO',
        'r': 70,
        'g': 139,
        'b': 105,
        'destination': 'Contenedor Rojo',
      },

      {
        'color': 'AZUL',
        'r': 245,
        'g': 180,
        'b': 100,
        'destination': 'Contenedor Azul',
      },

      {
        'color': 'VERDE',
        'r': 60,
        'g': 54,
        'b': 82,
        'destination': 'Contenedor Verde',
      },

      {
        'color': 'OTROS',
        'r': 120,
        'g': 120,
        'b': 120,
        'destination': 'Revisión Manual',
      },
    ];

    final selected = colors[random.nextInt(colors.length)];

    await _firestore.collection('classifications').add({
      ...selected,

      'sensorActive': true,

      'servoActive': true,

      'plant': 'La Paz',

      'timestamp': DateTime.now(),
    });
  }

  Stream<QuerySnapshot> getClassifications() {
    return _firestore
        .collection('classifications')
        .orderBy('timestamp', descending: true)
        .snapshots();
  }

  Stream<QuerySnapshot> getDashboardData() {
    return FirebaseFirestore.instance
        .collection('classifications')
        .orderBy('timestamp', descending: true)
        .snapshots();
  }
}
