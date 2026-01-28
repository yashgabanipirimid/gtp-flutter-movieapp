import 'dart:convert';

import 'package:http/http.dart' as http;

import '../config/api_config.dart';
import '../models/movie.dart';

class MovieController {
  Future<List<Movie>> fetchTrendingMovies() async {
    String url =
        ApiConstants.baseUrl +
        "/trending/movie/day?api_key=" +
        ApiConstants.apiKey;

    var response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      var data = jsonDecode(response.body);

      List moviesJson = data['results'];

      List<Movie> movies = moviesJson
          .map((item) => Movie.fromJson(item))
          .toList();

      return movies;
    } else {
      throw "can not fetch movies";
    }
  }
}
