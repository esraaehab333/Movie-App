import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:move_app/core/utils/enum.dart';
import 'package:move_app/tv/presentation/components/tv_horizontal_list.dart';
import 'package:move_app/tv/presentation/controller/tv_bloc.dart';
import 'package:move_app/tv/presentation/controller/tv_states.dart';

class TopRatedTvComponent extends StatelessWidget {
  const TopRatedTvComponent({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TvBloc, TvStates>(
      buildWhen: (previous, current) =>
          previous.topRatedState != current.topRatedState,
      builder: (context, state) {
        switch (state.topRatedState) {
          case RequestState.loading:
            return const TvSectionLoading();
          case RequestState.loaded:
            return TvHorizontalList(tvShows: state.topRatedTvShows);
          case RequestState.error:
            return TvSectionError(message: state.topRatedMessage);
        }
      },
    );
  }
}
