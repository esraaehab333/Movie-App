import 'package:dio/dio.dart';
import 'package:move_app/core/error/dio_exception.dart';
import 'package:move_app/core/error/exception.dart';
import 'package:move_app/core/network/error_message_model.dart';
import 'package:move_app/core/utils/app_constances.dart';
import 'package:move_app/tv/data/models/tv_detail_model.dart';
import 'package:move_app/tv/data/models/tv_show_model.dart';

abstract class BaseTvRemoteDataSource {
  Future<List<TvShowModel>> getAiringTodayTvShows();
  Future<List<TvShowModel>> getPopularTvShows();
  Future<List<TvShowModel>> getTopRatedTvShows();
  Future<TvDetailModel> getTvShowDetails(int tvId);
  Future<List<TvShowModel>> getTvShowRecommendations(int tvId);
}

class TvRemoteDataSource extends BaseTvRemoteDataSource {
  final Dio dio = Dio();

  ServerException handleDioError(dynamic error) {
    if (error is DioException) {
      return error.toServerException();
    } else if (error is Response) {
      final data = error.data;
      if (data is Map<String, dynamic>) {
        return ServerException(
          errorMessageModel: ErrorMessageModel.fromjson(data),
        );
      }
      return ServerException(
        errorMessageModel: ErrorMessageModel.fromjson({
          'status_code': error.statusCode ?? 0,
          'status_message': error.statusMessage ?? 'Something went wrong',
          'success': false,
        }),
      );
    }
    return const ServerException(
      errorMessageModel: ErrorMessageModel(
        statusCode: 0,
        statusMsg: 'Something went wrong',
        success: false,
      ),
    );
  }

  @override
  Future<List<TvShowModel>> getAiringTodayTvShows() async {
    try {
      final response = await dio.get(ApiConstance.airingTodayTvPath);
      if (response.statusCode == 200) {
        return List<TvShowModel>.from(
          (response.data["results"] as List).map(
            (e) => TvShowModel.fromJson(e),
          ),
        );
      } else {
        throw handleDioError(response);
      }
    } on DioException catch (e) {
      throw handleDioError(e);
    }
  }

  @override
  Future<List<TvShowModel>> getPopularTvShows() async {
    try {
      final response = await dio.get(ApiConstance.popularTvPath);
      if (response.statusCode == 200) {
        return List<TvShowModel>.from(
          (response.data["results"] as List).map(
            (e) => TvShowModel.fromJson(e),
          ),
        );
      } else {
        throw handleDioError(response);
      }
    } on DioException catch (e) {
      throw handleDioError(e);
    }
  }

  @override
  Future<List<TvShowModel>> getTopRatedTvShows() async {
    try {
      final response = await dio.get(ApiConstance.topRatedTvPath);
      if (response.statusCode == 200) {
        return List<TvShowModel>.from(
          (response.data["results"] as List).map(
            (e) => TvShowModel.fromJson(e),
          ),
        );
      } else {
        throw handleDioError(response);
      }
    } on DioException catch (e) {
      throw handleDioError(e);
    }
  }

  @override
  Future<TvDetailModel> getTvShowDetails(int tvId) async {
    try {
      final response = await dio.get(ApiConstance.tvDetailsPath(tvId));
      if (response.statusCode == 200) {
        return TvDetailModel.fromJson(response.data);
      } else {
        throw handleDioError(response);
      }
    } on DioException catch (e) {
      throw handleDioError(e);
    }
  }

  @override
  Future<List<TvShowModel>> getTvShowRecommendations(int tvId) async {
    try {
      final response = await dio.get(ApiConstance.tvRecommendationPath(tvId));
      if (response.statusCode == 200) {
        return List<TvShowModel>.from(
          (response.data["results"] as List).map(
            (e) => TvShowModel.fromJson(e),
          ),
        );
      } else {
        throw handleDioError(response);
      }
    } on DioException catch (e) {
      throw handleDioError(e);
    }
  }
}

