import 'package:flutter/material.dart';
import 'api_service.dart';
import 'movie_model.dart';

class MoviesPage extends StatefulWidget {
  const MoviesPage({super.key});

  @override
  State<MoviesPage> createState() => _MoviesPageState();
}

class _MoviesPageState extends State<MoviesPage> {

  late Future<List<Movie>> movies;

  @override
  void initState() {
    super.initState();
    movies = ApiService.getMovies();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Movies"),
      ),

      body: FutureBuilder<List<Movie>>(

        future: movies,

        builder: (context, snapshot) {

          if (snapshot.connectionState ==
              ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            return const Center(
              child: Text("Gagal mengambil data"),
            );
          }

          final movieList = snapshot.data!;

          return ListView.builder(

            itemCount: movieList.length,

            itemBuilder: (context, index) {

              final movie = movieList[index];

              return Card(

                margin: const EdgeInsets.all(8),

                child: ListTile(

                  leading: movie.image.isNotEmpty
                      ? Image.network(
                          movie.image,
                          width: 60,
                          fit: BoxFit.cover,
                        )
                      : const Icon(Icons.movie),

                  title: Text(movie.title),

                  subtitle: Text(movie.imdbId),

                  trailing: const Icon(
                    Icons.arrow_forward_ios,
                    color: Colors.pink,
                  ),

                  onTap: () {

                    ScaffoldMessenger.of(context).showSnackBar(

                      SnackBar(
                        content:
                            Text("${movie.title} dipilih"),
                      ),
                    );

                  },

                ),

              );
            },

          );
        },
      ),
    );
  }
}