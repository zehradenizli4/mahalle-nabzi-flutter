import 'package:flutter/material.dart';

void main() {
  runApp(const MahalleNabziApp());
}

class MahalleNabziApp extends StatelessWidget {
  const MahalleNabziApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MahalleNabzı',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFFFD700), 
          brightness: Brightness.light,
        ),
      ),
      home: const Scaffold(
        body: Center(
          child: Text('Uygulama Başlatılıyor...'),
        ),
      ),
    );
  }
}