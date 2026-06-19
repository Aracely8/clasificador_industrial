import 'package:flutter/material.dart';
import '../services/firebase_service.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 80, 104, 160),

      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 46, 59, 87),
        elevation: 0,

        title: const Text(
          "PlastEco ",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),

        centerTitle: true,
      ),

      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseService().getDashboardData(),

        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return const Center(child: Text("Error al cargar datos"));
          }

          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final docs = snapshot.data!.docs;

          Map<String, dynamic>? latestData;

          String fecha = "";
          String hora = "";

          if (docs.isNotEmpty) {
            latestData = docs.first.data() as Map<String, dynamic>;

            if (latestData['timestamp'] != null) {
              final timestamp = latestData['timestamp'] as Timestamp;

              final date = timestamp.toDate();

              fecha = DateFormat('dd/MM/yyyy').format(date);

              hora = DateFormat('HH:mm:ss').format(date);
            }
          }

          int redCount = 0;
          int blueCount = 0;
          int greenCount = 0;
          int otherCount = 0;

          for (var doc in docs) {
            final data = doc.data() as Map<String, dynamic>;

            switch (data['color']) {
              case 'ROJO':
                redCount++;
                break;

              case 'AZUL':
                blueCount++;
                break;

              case 'VERDE':
                greenCount++;
                break;

              default:
                otherCount++;
            }
          }

          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(16),

              child: Column(
                children: [
                  if (latestData != null)
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),

                      decoration: BoxDecoration(
                        color: const Color(0xFF1E293B),
                        borderRadius: BorderRadius.circular(20),
                      ),

                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: [
                          const Text(
                            "ESTADO DEL SISTEMA",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 15),

                          Text(
                            (latestData?['sensorActive'] ?? false)
                                ? " Sensor Activo"
                                : " Sensor Inactivo",
                            style: const TextStyle(
                              color: Color.fromARGB(255, 188, 185, 185),
                              fontSize: 18,
                            ),
                          ),

                          Text(
                            (latestData?['servoActive'] ?? false)
                                ? " Servo Activo"
                                : " Servo Inactivo",
                            style: const TextStyle(
                              color: Color.fromARGB(255, 188, 185, 185),
                              fontSize: 18,
                            ),
                          ),

                          const Text(
                            " Firebase Conectado",
                            style: TextStyle(
                              color: Color.fromARGB(255, 188, 185, 185),
                              fontSize: 18,
                            ),
                          ),

                          Text(
                            "🏭 Planta: ${latestData?['plant'] ?? 'La Paz'}",
                            style: const TextStyle(
                              color: Color.fromARGB(255, 188, 185, 185),
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const Divider(color: Color.fromARGB(203, 217, 206, 206)),

                          const Text(
                            "Última Clasificación",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 15),

                          Center(
                            child: Container(
                              width: 70,
                              height: 70,

                              decoration: BoxDecoration(
                                shape: BoxShape.circle,

                                color: latestData['color'] == 'ROJO'
                                    ? Colors.red
                                    : latestData['color'] == 'AZUL'
                                    ? Colors.blue
                                    : latestData['color'] == 'VERDE'
                                    ? Colors.green
                                    : Colors.orange,
                              ),
                            ),
                          ),

                          const SizedBox(height: 8),

                          Text(
                            "Color: ${latestData['color']}",
                            style: const TextStyle(
                              color: Color.fromARGB(255, 255, 255, 255),
                              fontSize: 18,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            "Destino: ${latestData['destination']}",
                            style: const TextStyle(
                              color: Color.fromARGB(255, 255, 255, 255),
                              fontSize: 18,
                            ),
                          ),

                          const SizedBox(height: 10),

                          Text(
                            "Fecha: $fecha",
                            style: const TextStyle(
                              color: Color.fromARGB(255, 255, 255, 255),
                              fontSize: 16,
                            ),
                          ),

                          Text(
                            "Hora: $hora",
                            style: const TextStyle(
                              color: Color.fromARGB(255, 255, 255, 255),
                              fontSize: 16,
                            ),
                          ),

                          const SizedBox(height: 8),

                          Text(
                            "Planta: ${latestData['plant'] ?? 'La Paz'}",
                            style: const TextStyle(
                              color: Color.fromARGB(255, 255, 255, 255),
                              fontSize: 18,
                            ),
                          ),
                          const Divider(color: Color.fromARGB(203, 217, 206, 206)),

                          const SizedBox(height: 10),

                          Text(
                            "RGB Detectado",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 10),

                          Text(
                            "R: ${latestData['r']}",
                            style: const TextStyle(
                              color: Colors.red,
                              fontSize: 18,
                            ),
                          ),

                          Text(
                            "G: ${latestData['g']}",
                            style: const TextStyle(
                              color: Colors.green,
                              fontSize: 18,
                            ),
                          ),

                          Text(
                            "B: ${latestData['b']}",
                            style: const TextStyle(
                              color: Colors.blue,
                              fontSize: 18,
                            ),
                          ),
                          const Divider(color: Color.fromARGB(203, 217, 206, 206)),

                          Text(
                            "Última Acción",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 10),

                          Text(
                            "Objeto enviado a: ${latestData['destination']}",
                            style: const TextStyle(
                              color: Color.fromARGB(203, 228, 240, 242),
                              fontSize: 18,
                            ),
                          ),
                          const Divider(color: Colors.white24),

                          Text(
                            (latestData['sensorActive'] ?? false)
                                ? "Sensor: Activo"
                                : "Sensor: Inactivo",

                            style: TextStyle(
                              color: latestData['sensorActive']
                                  ? Colors.green
                                  : Colors.red,
                              fontSize: 18,
                            ),
                          ),

                          Text(
                            (latestData['servoActive'] ?? false)
                                ? "Servo: Activo"
                                : "Servo: Inactivo",

                            style: TextStyle(
                              color: latestData['servoActive']
                                  ? Colors.green
                                  : Colors.red,
                              fontSize: 18,
                            ),
                          ),
                        ],
                      ),
                    ),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),

                    decoration: BoxDecoration(
                      color: const Color(0xFF1E293B),
                      borderRadius: BorderRadius.circular(20),
                    ),

                    child: Column(
                      children: [
                        const Text(
                          "CLASIFICACIONES TOTALES",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 15),

                        Text(
                          docs.length.toString(),
                          style: const TextStyle(
                            color: Colors.cyan,
                            fontSize: 40,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),

                  GridView.count(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),

                    crossAxisCount: 2,

                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,

                    children: [
                      buildColorCard(Colors.red, redCount.toString(), "ROJO"),

                      buildColorCard(Colors.blue, blueCount.toString(), "AZUL"),

                      buildColorCard(
                        Colors.green,
                        greenCount.toString(),
                        "VERDE",
                      ),

                      buildColorCard(
                        Colors.orange,
                        otherCount.toString(),
                        "OTROS",
                      ),
                    ],
                  ),
                  ElevatedButton(
                    onPressed: () async {
                      await FirebaseService().addClassification();

                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Registro enviado a Firebase"),
                        ),
                      );
                    },

                    child: const Text("Registrar Clasificación"),
                  ),
                  const SizedBox(height: 15),

                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),

                    decoration: BoxDecoration(
                      color: const Color(0xFF1E293B),
                      borderRadius: BorderRadius.circular(20),
                    ),

                    child: Column(
                      children: [
                        const Text(
                          "EFICIENCIA DEL SISTEMA",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 10),

                        LinearProgressIndicator(
                          value: 1.0,
                          minHeight: 12,
                          borderRadius: BorderRadius.circular(20),
                        ),

                        const SizedBox(height: 10),

                        const Text(
                          "100%",
                          style: TextStyle(
                            color: Colors.green,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildStatusCard({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: const Color(0xFF1E293B),
        borderRadius: BorderRadius.circular(20),
      ),

      child: Column(
        children: [
          Icon(icon, color: color, size: 45),

          const SizedBox(height: 12),

          Text(
            title,
            style: const TextStyle(color: Colors.white70, fontSize: 18),
          ),

          const SizedBox(height: 8),

          Text(
            value,
            style: TextStyle(
              color: color,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget buildColorCard(Color color, String value, String title) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B),
        borderRadius: BorderRadius.circular(20),
      ),

      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,

        children: [
          Container(
            width: 50,
            height: 50,

            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),

          const SizedBox(height: 15),

          Text(
            value,
            style: TextStyle(
              color: color,
              fontSize: 32,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          Text(
            title,
            style: const TextStyle(color: Colors.white70, fontSize: 18),
          ),
        ],
      ),
    );
  }
}
