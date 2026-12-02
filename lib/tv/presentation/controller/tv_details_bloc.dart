import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:move_app/core/utils/enum.dart';
import 'package:move_app/tv/domain/usecase/get_tv_details_usecase.dart';
import 'package:move_app/tv/domain/usecase/get_tv_recommendations_usecase.dart';
import 'package:move_app/tv/presentation/controller/tv_details_event.dart';
import 'package:move_app/tv/presentation/controller/tv_details_state.dart';

class TvDetailsBloc extends Bloc<TvDetailsEvent, TvDetailsState> {
  final GetTvDetailsUseCase getTvDetailsUseCase;
  final GetTvRecommendationsUseCase getTvRecommendationsUseCase;

  TvDetailsBloc(
    this.getTvDetailsUseCase,
    this.getTvRecommendationsUseCase,
  ) : super(const TvDetailsState()) {
    on<GetTvDetailsEvent>(_getTvDetails);
    on<GetTvRecommendationsEvent>(_getTvRecommendations);
  }

  Future<void> _getTvDetails(
      GetTvDetailsEvent event, Emitter<TvDetailsState> emit) async {
    final result =
        await getTvDetailsUseCase(TvDetailsParameters(id: event.id));
    result.fold(
      (l) => emit(state.copyWith(
        tvDetailState: RequestState.error,
        tvDetailMessage: l.message,
      )),
      (r) => emit(state.copyWith(
        tvDetail: r,
        tvDetailState: RequestState.loaded,
      )),
    );
  }

  Future<void> _getTvRecommendations(
      GetTvRecommendationsEvent event, Emitter<TvDetailsState> emit) async {
    final result = await getTvRecommendationsUseCase(
        TvRecommendationParameters(id: event.id));
    result.fold(
      (l) => emit(state.copyWith(
        recommendationsState: RequestState.error,
        recommendationsMessage: l.message,
      )),
      (r) => emit(state.copyWith(
        recommendations: r,
        recommendationsState: RequestState.loaded,
      )),
    );
  }
}
