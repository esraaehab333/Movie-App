import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:move_app/core/usecase/base_usecase.dart';
import 'package:move_app/core/utils/enum.dart';
import 'package:move_app/tv/domain/usecase/get_airing_today_tv_usecase.dart';
import 'package:move_app/tv/domain/usecase/get_popular_tv_usecase.dart';
import 'package:move_app/tv/domain/usecase/get_top_rated_tv_usecase.dart';
import 'package:move_app/tv/presentation/controller/tv_events.dart';
import 'package:move_app/tv/presentation/controller/tv_states.dart';

class TvBloc extends Bloc<TvEvents, TvStates> {
  final GetAiringTodayTvUseCase getAiringTodayTvUseCase;
  final GetPopularTvUseCase getPopularTvUseCase;
  final GetTopRatedTvUseCase getTopRatedTvUseCase;

  TvBloc(
    this.getAiringTodayTvUseCase,
    this.getPopularTvUseCase,
    this.getTopRatedTvUseCase,
  ) : super(const TvStates()) {
    on<GetAiringTodayTvEvent>(_getAiringTodayTv);
    on<GetPopularTvEvent>(_getPopularTv);
    on<GetTopRatedTvEvent>(_getTopRatedTv);
  }

  Future<void> _getAiringTodayTv(
      GetAiringTodayTvEvent event, Emitter<TvStates> emit) async {
    final result = await getAiringTodayTvUseCase(const NoParameters());
    result.fold(
      (l) => emit(state.copyWith(
        airingTodayState: RequestState.error,
        airingTodayMessage: l.message,
      )),
      (r) => emit(state.copyWith(
        airingTodayTvShows: r,
        airingTodayState: RequestState.loaded,
      )),
    );
  }

  Future<void> _getPopularTv(
      GetPopularTvEvent event, Emitter<TvStates> emit) async {
    final result = await getPopularTvUseCase(const NoParameters());
    result.fold(
      (l) => emit(state.copyWith(
        popularState: RequestState.error,
        popularMessage: l.message,
      )),
      (r) => emit(state.copyWith(
        popularTvShows: r,
        popularState: RequestState.loaded,
      )),
    );
  }

  Future<void> _getTopRatedTv(
      GetTopRatedTvEvent event, Emitter<TvStates> emit) async {
    final result = await getTopRatedTvUseCase(const NoParameters());
    result.fold(
      (l) => emit(state.copyWith(
        topRatedState: RequestState.error,
        topRatedMessage: l.message,
      )),
      (r) => emit(state.copyWith(
        topRatedTvShows: r,
        topRatedState: RequestState.loaded,
      )),
    );
  }
}
