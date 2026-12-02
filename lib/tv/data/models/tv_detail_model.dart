import 'package:move_app/movies/data/models/genres_model.dart';
import 'package:move_app/tv/domain/entities/tv_detail.dart';

class TvDetailModel extends TvDetail {
  const TvDetailModel({
    required super.id,
    required super.name,
    super.backdropPath,
    super.posterPath,
    required super.genres,
    required super.overview,
    required super.firstAirDate,
    required super.numberOfSeasons,
    required super.numberOfEpisodes,
    required super.voteAverage,
  });

  factory TvDetailModel.fromJson(Map<String, dynamic> json) => TvDetailModel(
        id: json["id"] ?? 0,
        name: json["name"] ?? json["original_name"] ?? "",
        backdropPath: json["backdrop_path"],
        posterPath: json["poster_path"],
        genres: json["genres"] != null
            ? List<GenresModel>.from(
                json["genres"].map((x) => GenresModel.fromJson(x)))
            : [],
        overview: json["overview"] ?? "",
        firstAirDate: json["first_air_date"] ?? "",
        numberOfSeasons: json["number_of_seasons"] ?? 0,
        numberOfEpisodes: json["number_of_episodes"] ?? 0,
        voteAverage: (json["vote_average"] as num?)?.toDouble() ?? 0.0,
      );
}
