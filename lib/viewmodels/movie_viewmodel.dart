import 'package:flutter/material.dart';
import '../models/movie.dart';
import '../services/tmdb_service.dart';

class MovieViewModel extends ChangeNotifier {
  final TmdbService service = TmdbService();

  List<Movie> movies = [];
  int page = 1;
  bool isLoading = false;
  bool isSearching = false;
  String keyword = '';

  Future<void> loadMovies({bool reset = false}) async {
    if (isLoading) return;

    if (reset) {
      page = 1;
      movies.clear();
    }

    isLoading = true;
    notifyListeners();

    List<Movie> result;
    if (isSearching) {
      result = await service.searchMovies(keyword, page);
    } else {
      result = await service.getPopularMovie(page);
    }

    movies.addAll(result);
    page++;
    isLoading = false;
    notifyListeners();
  }

  void search(String text) {
    keyword = text;
    isSearching = true;
    loadMovies(reset: true);
  }

  void backToHome() {
    keyword = '';
    isSearching = false;
    loadMovies(reset: true);
  }
}
