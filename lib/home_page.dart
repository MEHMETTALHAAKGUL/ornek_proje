import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.black, Colors.blueGrey],
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.movie_filter, size: 100, color: Colors.white70),
            const SizedBox(height: 20),
            const Text(
              "NOLAN REHBERİ",
              style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, letterSpacing: 4),
            ),
            const Padding(
              padding: EdgeInsets.all(20.0),
              child: Text(
                "Zaman ve Mekanın Ötesine Bir Yolculuk",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Colors.white60),
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.white24),
              onPressed: () => Navigator.pushNamed(context, '/list'),
              child: const Text("Keşfetmeye Başla", style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }
}