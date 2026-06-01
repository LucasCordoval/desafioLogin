import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:desafiologin/pages/tela_Principal.dart';

void main() {
  runApp(
    DevicePreview(
      builder: (context) => MeuApp(),
    ),
  );
}

class MeuApp extends StatelessWidget {
  const MeuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        useMaterial3: true,
         colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          secondary: Colors.amber
         ),
      ),

      home: const TelaPricipal(),
    );
  }
}
