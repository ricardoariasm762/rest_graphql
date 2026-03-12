import 'package:flutter/material.dart';
import '../services/rest_service.dart';

class RestScreen extends StatelessWidget {
  final RestService service = RestService();

  RestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Anime REST")),

      body: FutureBuilder(
        future: service.getTopAnime(),

        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return const Center(child: Text("Error cargando datos"));
          }

          final animeList = snapshot.data as List;

          return ListView.builder(
            itemCount: animeList.length,

            itemBuilder: (context, index) {
              final anime = animeList[index];

              return ListTile(
                leading: Image.network(
                  anime["images"]["jpg"]["image_url"],
                  width: 50,
                  height: 70,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return const Icon(Icons.broken_image);
                  },
                ),

                title: Text(anime["title"]),

                subtitle: Text("Score: ${anime["score"] ?? "N/A"}"),
              );
            },
          );
        },
      ),
    );
  }
}
