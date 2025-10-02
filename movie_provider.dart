import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/movie_response.dart';
import '../services/movie_service.dart';

final movieServiceProvider = Provider<MovieService>((ref) => MovieService());

final moviesProvider = FutureProvider<MovieResponse>((ref) async {
  final service = ref.watch(movieServiceProvider);
  return service.fetchMovies();
});
