import 'package:flutter/material.dart';

import '../config/api_config.dart';
import '../models/movie.dart';

class MovieDetail extends StatelessWidget {
  final Movie movie;

  const MovieDetail({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(movie.title)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Image.network("${ApiConstants.imageUrl}${movie.poster}"),
            const SizedBox(height: 16),
            Text(movie.overview, style: const TextStyle(fontSize: 16)),
          ],
        ),
      ),
    );
  }
}
