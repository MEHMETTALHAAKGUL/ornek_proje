import 'package:flutter/material.dart';
import 'home_page.dart';
import 'movie_list_page.dart';

void main() {
  runApp(const NolanGuideApp());
}

class NolanGuideApp extends StatelessWidget {
  const NolanGuideApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Nolan Film Rehberi',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark, // Sinematik bir hava için koyu tema
        primarySwatch: Colors.blueGrey,
        useMaterial3: true,
      ),
      // Navigasyon: İsimlendirilmiş rotalar kullanımı
      initialRoute: '/',
      routes: {
        '/': (context) => const HomePage(),
        '/list': (context) => const MovieListPage(),
      },
    );
  }
}