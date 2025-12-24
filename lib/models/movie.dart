import 'cast.dart';
import 'trailer.dart';

class Movie {
  final int id;
  final String title;
  final String posterPath;
  final String overView;
  final String releaseDate;
  final double voteAverage;
  final List<Cast> cast;
  final List<Trailer> trailers;

  Movie({
    required this.id,
    required this.title,
    required this.posterPath,
    required this.overView,
    required this.releaseDate,
    required this.voteAverage,
    this.cast = const [],
    this.trailers = const [],
  });

  factory Movie.fromJson(Map<String, dynamic> json) {
    return Movie(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      posterPath: json['poster_path'] ?? '',
      overView: json['overview'] ?? '',
      releaseDate: json['release_date'] ?? '',
      voteAverage: (json['vote_average'] != null)
          ? (json['vote_average'] as num).toDouble()
          : 0.0,
    );
  }
}
