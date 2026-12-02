import 'package:equatable/equatable.dart';
import 'package:move_app/movies/domain/entities/genres.dart';

class TvDetail extends Equatable {
  final int id;
  final String name;
  final String? backdropPath;
  final String? posterPath;
  final List<Genres> genres;
  final String overview;
  final String firstAirDate;
  final int numberOfSeasons;
  final int numberOfEpisodes;
  final double voteAverage;

  const TvDetail({
    required this.id,
    required this.name,
    this.backdropPath,
    this.posterPath,
    required this.genres,
    required this.overview,
    required this.firstAirDate,
    required this.numberOfSeasons,
    required this.numberOfEpisodes,
    required this.voteAverage,
  });

  @override
  List<Object?> get props => [
        id,
        name,
        backdropPath,
        posterPath,
        genres,
        overview,
        firstAirDate,
        numberOfSeasons,
        numberOfEpisodes,
        voteAverage,
      ];
}
