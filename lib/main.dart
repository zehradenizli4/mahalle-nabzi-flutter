import 'package:flutter/material.dart';
import 'package:mahalle_nabzi_flutter/screens/splash_screen.dart'; 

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
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent,
          elevation: 0,
          centerTitle: true,
          iconTheme: IconThemeData(color: Colors.black),
        ),
      ),
      home: const SplashScreen(),
    );
  }
}