class ApiConstance {
  static const String basurl = "https://api.themoviedb.org/3";
  static const String apiKey = String.fromEnvironment('TMDB_API_KEY');
  static const String nowPlayingMoviePath =
      "$basurl/movie/now_playing?api_key=$apiKey";
  static const String popularMoviesPath =
      "$basurl/movie/popular?api_key=$apiKey";
  static const String topRatedMoviePath =
      "$basurl/movie/top_rated?api_key=$apiKey";
  static String movieDetailsPath(int movieId) =>
      "$basurl/movie/$movieId?api_key=$apiKey";
  static String recommendationPath(int movieId) =>
      "$basurl/movie/$movieId/recommendations?api_key=$apiKey";
  static const String baseImageUrl = "https://image.tmdb.org/t/p/w500";
  static String imageUrl(String path) => "$baseImageUrl$path";
  static const String upcomingMoviesPath = "$basurl/movie/upcoming?api_key=$apiKey";
  static String similarMoviesPath(int id) => "$basurl/movie/$id/similar?api_key=$apiKey";
  static String movieCreditsPath(int id)  => "$basurl/movie/$id/credits?api_key=$apiKey";
  static String movieVideosPath(int id)   => "$basurl/movie/$id/videos?api_key=$apiKey";
  static String movieImagesPath(int id)   => "$basurl/movie/$id/images?api_key=$apiKey";
  static String movieReviewsPath(int id)  => "$basurl/movie/$id/reviews?api_key=$apiKey";

  // TV Series
  static const String airingTodayTvPath =
      "$basurl/tv/airing_today?api_key=$apiKey";
  static const String onTheAirTvPath = "$basurl/tv/on_the_air?api_key=$apiKey";
  static const String popularTvPath = "$basurl/tv/popular?api_key=$apiKey";
  static const String topRatedTvPath = "$basurl/tv/top_rated?api_key=$apiKey";
  static String tvDetailsPath(int tvId) => "$basurl/tv/$tvId?api_key=$apiKey";
  static String tvRecommendationPath(int tvId) =>
      "$basurl/tv/$tvId/recommendations?api_key=$apiKey";
  static String tvSeasonPath(int tvId, int season) =>
      "$basurl/tv/$tvId/season/$season?api_key=$apiKey";
}
