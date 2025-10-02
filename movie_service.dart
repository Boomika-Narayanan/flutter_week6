import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/movie_response.dart';

class MovieService {
  static const String apiKey = 'ed96384b58c8f9c05a589d7d5e457c53'; 
  static const String baseUrl = 'https://api.themoviedb.org/3';

  Future<MovieResponse> fetchMovies() async {
    final url = Uri.parse(
      '$baseUrl/discover/movie?api_key=$apiKey'
      '&with_original_language=ta'
      '&region=IN'
      '&primary_release_date.gte=2024-01-01'
      '&primary_release_date.lte=2025-12-31'
      '&sort_by=popularity.desc'
      '&language=ta-IN'
      '&page=1',
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final jsonData = json.decode(response.body);
      return MovieResponse.fromJson(jsonData);
    } else {
      throw Exception('Failed to load Tamil movies');
    }
  }
}
