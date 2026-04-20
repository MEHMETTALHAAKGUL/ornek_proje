import 'package:flutter/material.dart';

class MovieDetailPage extends StatelessWidget {
  final Map<String, String> movie;
  
  // Constructor üzerinden seçilen filmin verilerini alıyoruz
  const MovieDetailPage({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(movie['name']!)),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Film Afişi
            Image.network(
              movie['img']!, 
              width: double.infinity, 
              height: 400, 
              fit: BoxFit.cover
            ),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Film Adı ve Yılı
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        movie['name']!, 
                        style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold)
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.blueGrey.withOpacity(0.3),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(movie['year']!),
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),
                  const Divider(color: Colors.white24),
                  const SizedBox(height: 15),
                  const Text(
                    "Film Hakkında", 
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: Colors.blueGrey)
                  ),
                  const SizedBox(height: 10),
                  // Dinamik Açıklama Kısmı
                  Text(
                    movie['desc']!, // Listeden gelen özgün metin buraya basılıyor
                    style: const TextStyle(fontSize: 16, height: 1.6, color: Colors.white70),
                  ),
                  const SizedBox(height: 30),
                  // Geri Dön Butonu
                  Center(
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blueGrey,
                        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
                      ),
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                      label: const Text("Listeye Dön", style: TextStyle(color: Colors.white)),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}