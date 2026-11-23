import 'package:move_app/movies/domain/entities/recommendatoin.dart';

class RecommendationModel extends Recommendation {
  const RecommendationModel({
    required super.id,
    super.backdropPath,
    super.posterPath,
    super.title,
    super.voteAverage,
  });

  factory RecommendationModel.fromJson(Map<String, dynamic> json) =>
      RecommendationModel(
        id: json["id"] ?? 0,
        backdropPath: json["backdrop_path"],
        posterPath: json["poster_path"],
        title: json["title"],
        voteAverage: (json["vote_average"] as num?)?.toDouble(),
      );
}
