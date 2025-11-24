import 'package:flutter/material.dart';

class TextformScreen extends StatefulWidget {
  const TextformScreen({super.key});

  @override
  State<TextformScreen> createState() => _TextformScreenState();
}

class _TextformScreenState extends State<TextformScreen> {
  final formKey = GlobalKey<FormState>();

  String nombre = "";
  String correo = "";
  String mensaje = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Formularios'),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16.0),

        child: Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [

              
              const Text(
                "Ingrese sus datos:",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),

              
              TextFormField(
                decoration: const InputDecoration(
                  labelText: "Nombre",
                  border: OutlineInputBorder(),
                ),
                onChanged: (value) => nombre = value,
                validator: (value) =>
                    value == null || value.isEmpty ? "Digite su nombre" : null,
              ),
              const SizedBox(height: 20),

              
              TextFormField(
                decoration: const InputDecoration(
                  labelText: "Correo",
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.emailAddress,
                onChanged: (value) => correo = value,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Digite su correo";
                  }
                  if (!value.contains("@")) {
                    return "Correo no válido";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),

              
              TextFormField(
                decoration: const InputDecoration(
                  labelText: "Mensaje",
                  border: OutlineInputBorder(),
                ),
                maxLines: 3,
                onChanged: (value) => mensaje = value,
              ),
              const SizedBox(height: 30),

              
              ElevatedButton(
                onPressed: () {
                  if (formKey.currentState!.validate()) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Formulario enviado")),
                    );
                  }
                },
                child: const Text("Enviar"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
