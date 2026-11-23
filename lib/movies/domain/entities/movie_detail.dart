import 'package:equatable/equatable.dart';
import 'package:move_app/movies/domain/entities/genres.dart';

class MovieDetail extends Equatable {
  final int id;
  final String title;
  final String? backdropPath;
  final String? posterPath;
  final List<Genres> genres;
  final String overview;
  final String releaseDate;
  final int runtime;
  final double voteAverage;

  const MovieDetail({
    required this.id,
    required this.title,
    this.backdropPath,
    this.posterPath,
    required this.genres,
    required this.overview,
    required this.releaseDate,
    required this.runtime,
    required this.voteAverage,
  });

  @override
  List<Object?> get props => [
        id,
        title,
        backdropPath,
        posterPath,
        genres,
        overview,
        releaseDate,
        runtime,
        voteAverage,
      ];
}
