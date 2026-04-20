import 'package:flutter/material.dart';
import 'movie_detail_page.dart';

class MovieListPage extends StatelessWidget {
  const MovieListPage({super.key});

  // Filmlerin bilgilerini tutan liste - Açıklamalar özgünleştirildi
  final List<Map<String, String>> movies = const [
    {
      "name": "Inception", 
      "year": "2010", 
      "img": "https://m.media-amazon.com/images/M/MV5BMjAxMzY3NjcxNF5BMl5BanBnXkFtZTcwNTI5OTM0Mw@@._V1_.jpg",
      "desc": "Rüyalar içinde rüya gördüğümüz, zihin hırsızlığı yapan bir ekibin hikayesi. Nolan bu filmde gerçeklik algımızı sorgulatıyor. Cobb karakterinin çocuklarına kavuşma çabası ve o meşhur topaç sahnesi sinemanın unutulmazları arasında."
    },
    {
      "name": "Interstellar", 
      "year": "2014", 
      "img": "https://m.media-amazon.com/images/M/MV5BZjdkOTU3MDktN2IxOS00OGEyLWFmMjktY2FiMmZkNWIyODZiXkEyXkFqcGdeQXVyMTMxODk2OTU@._V1_.jpg",
      "desc": "Dünya yaşanmaz bir hale geldiğinde, insanlığın kurtuluşu için uzayın derinliklerine, kara deliklerin içine yapılan duygusal bir yolculuk. Bir babanın kızına verdiği sözü tutma çabası ve zamanın göreceliği harika işlenmiş."
    },
    {
      "name": "The Dark Knight", 
      "year": "2008", 
      "img": "https://m.media-amazon.com/images/M/MV5BMTMxNTMwODM0NF5BMl5BanBnXkFtZTcwODAyMTk2Mw@@._V1_.jpg",
      "desc": "Sadece bir süper kahraman filmi değil, aynı zamanda bir suç draması. Heath Ledger'ın efsanevi Joker performansı ve Batman'in adalet arayışı arasındaki ince çizgi... Gotham'ın kaosa sürüklenişini izlerken iyilik ve kötülüğü sorguluyoruz."
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Nolan Başyapıtları"),
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: movies.length,
        itemBuilder: (context, index) {
          return Card(
            elevation: 4,
            margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            child: ListTile(
              contentPadding: const EdgeInsets.all(10),
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                  movies[index]['img']!, 
                  width: 60, 
                  height: 90, 
                  fit: BoxFit.cover
                ),
              ),
              title: Text(
                movies[index]['name']!, 
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)
              ),
              subtitle: Text("Yayın Yılı: ${movies[index]['year']}"),
              trailing: const Icon(Icons.arrow_forward_ios, color: Colors.blueGrey),
              onTap: () {
                // Tıklanan filmin tüm verisini detay sayfasına gönderiyoruz
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => MovieDetailPage(movie: movies[index]),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}