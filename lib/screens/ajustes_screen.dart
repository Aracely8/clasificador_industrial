import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),

      appBar: AppBar(
        title: const Text("Configuración"),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 64, 96, 164),
      ),

      body: ListView(

        children: const [

          ListTile(
            leading: Icon(
              Icons.sensors,
              color: Colors.green,
            ),
            title: Text(
              "Sensor conectado",
              style: TextStyle(color: Colors.white),
            ),
          ),

          ListTile(
            leading: Icon(
              Icons.memory,
              color: Colors.blue,
            ),
            title: Text(
              "Arduino conectado",
              style: TextStyle(color: Colors.white),
            ),
          ),

          ListTile(
            leading: Icon(
              Icons.settings,
              color: Colors.orange,
            ),
            title: Text(
              "Calibrar sensor",
              style: TextStyle(color: Colors.white),
            ),
          ),

          ListTile(
            leading: Icon(
              Icons.restart_alt,
              color: Colors.red,
            ),
            title: Text(
              "Reiniciar contadores",
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}