import 'package:flutter/material.dart';

class SlidersScreen extends StatefulWidget {
  const SlidersScreen({super.key});

  @override
  State<SlidersScreen> createState() => _SlidersScreenState();
}

class _SlidersScreenState extends State<SlidersScreen> {

  double volumenAudio = 60;
  double volumenNotificaciones = 40;
  double volumenAlarma = 80;
  double volumenLlamada = 50;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Deslizadores"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            _buildSliderTile(
              icon: Icons.music_note,
              title: "Volumen de audio",
              value: volumenAudio,
              onChanged: (v) => setState(() => volumenAudio = v),
            ),

            _buildSliderTile(
              icon: Icons.notifications,
              title: "Volumen de notificaciones",
              value: volumenNotificaciones,
              onChanged: (v) => setState(() => volumenNotificaciones = v),
            ),

            _buildSliderTile(
              icon: Icons.alarm,
              title: "Volumen de alarma",
              value: volumenAlarma,
              onChanged: (v) => setState(() => volumenAlarma = v),
            ),

            _buildSliderTile(
              icon: Icons.call,
              title: "Volumen de llamada",
              value: volumenLlamada,
              onChanged: (v) => setState(() => volumenLlamada = v),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSliderTile({
    required IconData icon,
    required String title,
    required double value,
    required Function(double) onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 30),
            const SizedBox(width: 10),
            Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),

        Slider(
          value: value,
          min: 0,
          max: 100,
          divisions: 20,
          label: value.toStringAsFixed(0),
          onChanged: onChanged,
        ),

        Align(
          alignment: Alignment.centerRight,
          child: Text(
            "${value.toStringAsFixed(0)}%",
            style: const TextStyle(
              fontSize: 14,
              color: Colors.grey,
            ),
          ),
        ),

        const SizedBox(height: 25),
      ],
    );
  }
}
