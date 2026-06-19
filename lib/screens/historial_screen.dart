import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../services/firebase_service.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 80, 104, 160),

      appBar: AppBar(
        title: const Text("Historial"),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 46, 59, 87),
      ),

      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseService().getClassifications(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return const Center(child: Text("Error al cargar datos"));
          }

          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final docs = snapshot.data!.docs;

          return ListView.builder(
            itemCount: docs.length,

            itemBuilder: (context, index) {
              final data = docs[index].data() as Map<String, dynamic>;
              String fecha = "";
              String hora = "";

              if (data['timestamp'] != null) {
                final timestamp = data['timestamp'] as Timestamp;

                final date = timestamp.toDate();

                fecha = "${date.day}/${date.month}/${date.year}";

                hora = "${date.hour}:${date.minute}:${date.second}";
              }

              Color itemColor;

              switch (data['color']) {
                case 'ROJO':
                  itemColor = Colors.red;
                  break;

                case 'AZUL':
                  itemColor = Colors.blue;
                  break;

                case 'VERDE':
                  itemColor = Colors.green;
                  break;

                default:
                  itemColor = Colors.orange;
              }

              return Card(
                color: const Color.fromARGB(183, 199, 207, 221),

                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),

                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),

                child: ListTile(
                  leading: CircleAvatar(backgroundColor: itemColor),

                  title: Text(
                    data['color'],
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),

                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      Text(data['destination']),

                      const SizedBox(height: 5),

                      Text("RGB: ${data['r']}, ${data['g']}, ${data['b']}"),

                      Text("Planta: ${data['plant'] ?? 'La Paz'}"),

                      Text("Fecha: $fecha"),

                      Text("Hora: $hora"),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
