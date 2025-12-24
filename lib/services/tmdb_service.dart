import 'package:dio/dio.dart';
import '../models/movie.dart';
import '../models/cast.dart';
import '../models/trailer.dart';

class TmdbService {
  final Dio _dio = Dio();
  final String _apiKey = 'd06581e9ed313a779145cca645dcde00';
  final String _baseUrl = 'https://api.themoviedb.org/3';

  Future<List<Movie>> getPopularMovie(int page) async {
    final response = await _dio.get(
      '$_baseUrl/movie/popular',
      queryParameters: {'api_key': _apiKey, 'language': 'en-US', 'page': page},
    );
    final List data = response.data['results'];
    return data.map((e) => Movie.fromJson(e)).toList();
  }

  Future<List<Movie>> searchMovies(String query, int page) async {
    final response = await _dio.get(
      '$_baseUrl/search/movie',
      queryParameters: {'api_key': _apiKey, 'query': query, 'page': page},
    );
    final List data = response.data['results'];
    return data.map((e) => Movie.fromJson(e)).toList();
  }

  Future<List<Cast>> getCast(int movieId) async {
    final response = await _dio.get(
      '$_baseUrl/movie/$movieId/credits',
      queryParameters: {'api_key': _apiKey},
    );
    final List data = response.data['cast'];
    return data.map((e) => Cast.fromJson(e)).toList();
  }

  Future<List<Trailer>> getTrailers(int movieId) async {
    final response = await _dio.get(
      '$_baseUrl/movie/$movieId/videos',
      queryParameters: {'api_key': _apiKey},
    );
    final List data = response.data['results'];
    return data.map((e) => Trailer.fromJson(e)).toList();
  }
}
