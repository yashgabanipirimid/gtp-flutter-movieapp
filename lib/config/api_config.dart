import 'package:flutter_dotenv/flutter_dotenv.dart';

class ApiConstants {
  static String apiKey = dotenv.env['TMDB_API_KEY'] ?? '';
  static String baseUrl = dotenv.env['TMDB_BASE_URL'] ?? '';
  static String imageUrl = dotenv.env['TMDB_IMAGE_URL'] ?? '';
}
