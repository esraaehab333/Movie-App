import 'package:move_app/movies/data/models/genres_model.dart';
import 'package:move_app/movies/domain/entities/movie_detail.dart';

class MovieDetailsModel extends MovieDetail {
  const MovieDetailsModel({
    required super.id,
    required super.title,
    super.backdropPath,
    super.posterPath,
    required super.genres,
    required super.overview,
    required super.releaseDate,
    required super.runtime,
    required super.voteAverage,
  });

  factory MovieDetailsModel.fromJson(Map<String, dynamic> json) =>
      MovieDetailsModel(
        id: json["id"] ?? 0,
        title: json["title"] ?? "",
        backdropPath: json["backdrop_path"],
        posterPath: json["poster_path"],
        genres: json["genres"] != null
            ? List<GenresModel>.from(
                json["genres"].map((x) => GenresModel.fromJson(x)))
            : [],
        overview: json["overview"] ?? "",
        releaseDate: json["release_date"] ?? "",
        runtime: json["runtime"] ?? 0,
        voteAverage: (json["vote_average"] as num?)?.toDouble() ?? 0.0,
      );
}
