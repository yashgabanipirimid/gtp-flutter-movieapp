import 'package:flutter/material.dart';

import '../config/api_config.dart';
import '../controllers/movie_controller.dart';
import '../models/movie.dart';
import 'movie_detail.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final MovieController movieController = MovieController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Trending Movies")),
      body: FutureBuilder(
        future: movieController.fetchTrendingMovies(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text("something went wrong"));
          }

          List<Movie> movies = snapshot.data ?? [];

          return ListView.builder(
            itemCount: movies.length,
            itemBuilder: (context, index) {
              Movie movie = movies[index];

              return ListTile(
                leading: Image.network(
                  ApiConstants.imageUrl + movie.poster,
                  width: 50,
                ),
                title: Text(movie.title),
                subtitle: Text("rating: ${movie.rating}"),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => MovieDetail(movie: movie),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
