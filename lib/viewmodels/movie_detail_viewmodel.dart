import 'package:flutter/material.dart';
import '../models/movie.dart';
import '../models/cast.dart';
import '../models/trailer.dart';
import '../services/tmdb_service.dart';

class MovieDetailViewModel extends ChangeNotifier {
  final TmdbService service = TmdbService();

  Movie? movie;
  List<Cast> cast = [];
  List<Trailer> trailers = [];
  bool isLoading = false;

  Future<void> loadMovieDetail(Movie selectedMovie) async {
    isLoading = true;
    notifyListeners();

    movie = selectedMovie;
    cast = await service.getCast(selectedMovie.id);
    trailers = await service.getTrailers(selectedMovie.id);

    isLoading = false;
    notifyListeners();
  }
}
