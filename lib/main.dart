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

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Geçici logo simgesi
            Icon(Icons.layers, size: 80, color: Color(0xFFFFD700)),
            SizedBox(height: 20),
            // Dönen yükleme halkası
            CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(Color(0xFFFFD700)),
            ),
          ],
        ),
      ),
    );
  }
}