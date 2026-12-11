import 'package:flutter/material.dart';
import 'screens/beranda_screen.dart';

void main() => runApp(const PerpusKuApp());

/// Root aplikasi PerpusKu Mini.
class PerpusKuApp extends StatelessWidget {
  const PerpusKuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'PerpusKu Mini',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF5F5F7),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0071E3),
        ),
      ),
      home: const BerandaScreen(),
    );
  }
}
