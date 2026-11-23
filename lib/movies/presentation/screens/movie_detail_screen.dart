import 'package:animate_do/animate_do.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:move_app/core/services/services_locator.dart';
import 'package:move_app/core/utils/app_constances.dart';
import 'package:move_app/core/utils/enum.dart';
import 'package:move_app/movies/domain/entities/movie_detail.dart';
import 'package:move_app/movies/presentation/controller/movie_details_bloc.dart';
import 'package:shimmer/shimmer.dart';

class MovieDetailScreen extends StatelessWidget {
  final int id;

  const MovieDetailScreen({super.key, required this.id});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<MovieDetailsBloc>()
        ..add(GetMovieDetailsEvent(id: id))
        ..add(GetMovieRecommendationEvent(id: id)),
      lazy: false,
      child: const Scaffold(
        body: MovieDetailContent(),
      ),
    );
  }
}

class MovieDetailContent extends StatelessWidget {
  const MovieDetailContent({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MovieDetailsBloc, MovieDetailsState>(
      builder: (context, state) {
        switch (state.movieDetailsState) {
          case RequestState.loading:
            return const Center(
              child: CircularProgressIndicator(color: Color(0xFFE50914)),
            );
          case RequestState.loaded:
            final details = state.movieDetails!;
            return CustomScrollView(
              key: const Key('movieDetailScrollView'),
              physics: const BouncingScrollPhysics(),
              slivers: [
                _DetailsAppBar(details: details),
                SliverToBoxAdapter(
                  child: FadeInUp(
                    from: 20,
                    duration: const Duration(milliseconds: 500),
                    child: _DetailsInfo(details: details),
                  ),
                ),
                const SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(16.0, 16.0, 16.0, 12.0),
                    child: _SectionTitle(title: 'More Like This'),
                  ),
                ),
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(16.0, 0.0, 16.0, 24.0),
                  sliver: _showRecommendations(),
                ),
              ],
            );
          case RequestState.error:
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.wifi_off_rounded,
                        color: Colors.white38, size: 48.0),
                    const SizedBox(height: 12.0),
                    Text(
                      state.message,
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: Colors.white70),
                    ),
                    const SizedBox(height: 16.0),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFE50914),
                      ),
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Go Back'),
                    ),
                  ],
                ),
              ),
            );
        }
      },
    );
  }

  Widget _showRecommendations() {
    return BlocBuilder<MovieDetailsBloc, MovieDetailsState>(
      builder: (context, state) {
        if (state.recommendationState == RequestState.loading) {
          return SliverGrid(
            delegate: SliverChildBuilderDelegate(
              (context, index) => Shimmer.fromColors(
                baseColor: const Color(0xFF1B1B22),
                highlightColor: const Color(0xFF2A2A35),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.black,
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                ),
              ),
              childCount: 6,
            ),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              mainAxisSpacing: 10.0,
              crossAxisSpacing: 10.0,
              childAspectRatio: 0.67,
              crossAxisCount: 3,
            ),
          );
        }

        if (state.recommendation.isEmpty) {
          return const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 20.0),
              child: Text(
                'No recommendations found.',
                style: TextStyle(color: Colors.white54),
              ),
            ),
          );
        }

        return SliverGrid(
          delegate: SliverChildBuilderDelegate(
            (context, index) {
              final recommendation = state.recommendation[index];
              final posterPath =
                  recommendation.posterPath ?? recommendation.backdropPath;

              return FadeInUp(
                from: 20,
                duration: const Duration(milliseconds: 500),
                child: GestureDetector(
                  onTap: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            MovieDetailScreen(id: recommendation.id),
                      ),
                    );
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10.0),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.3),
                          blurRadius: 4.0,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10.0),
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          (posterPath == null || posterPath.isEmpty)
                              ? Container(
                                  color: const Color(0xFF1B1B22),
                                  child: const Center(
                                    child: Icon(Icons.movie,
                                        color: Colors.white24, size: 30),
                                  ),
                                )
                              : CachedNetworkImage(
                                  imageUrl: ApiConstance.imageUrl(posterPath),
                                  fit: BoxFit.cover,
                                  placeholder: (context, url) =>
                                      Shimmer.fromColors(
                                    baseColor: const Color(0xFF1B1B22),
                                    highlightColor: const Color(0xFF2A2A35),
                                    child: Container(color: Colors.black),
                                  ),
                                  errorWidget: (context, url, error) =>
                                      Container(
                                    color: const Color(0xFF1B1B22),
                                    child: const Icon(Icons.broken_image,
                                        color: Colors.white24),
                                  ),
                                ),
                          if (recommendation.voteAverage != null &&
                              recommendation.voteAverage! > 0)
                            Positioned(
                              top: 6,
                              right: 6,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 5, vertical: 2),
                                decoration: BoxDecoration(
                                  color: Colors.black.withValues(alpha: 0.75),
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const Icon(Icons.star_rounded,
                                        color: Colors.amber, size: 10),
                                    const SizedBox(width: 2),
                                    Text(
                                      recommendation.voteAverage!
                                          .toStringAsFixed(1),
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 9,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
            childCount: state.recommendation.length,
          ),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            mainAxisSpacing: 10.0,
            crossAxisSpacing: 10.0,
            childAspectRatio: 0.67,
            crossAxisCount: 3,
          ),
        );
      },
    );
  }
}

class _DetailsAppBar extends StatelessWidget {
  final MovieDetail details;

  const _DetailsAppBar({required this.details});

  @override
  Widget build(BuildContext context) {
    final backdrop = details.backdropPath ?? details.posterPath;
    final width = MediaQuery.of(context).size.width;

    return SliverAppBar(
      pinned: true,
      expandedHeight: 300.0,
      backgroundColor: const Color(0xFF101014),
      leading: Padding(
        padding: const EdgeInsets.all(8.0),
        child: CircleAvatar(
          backgroundColor: Colors.black.withValues(alpha: 0.6),
          child: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white, size: 20),
            onPressed: () => Navigator.pop(context),
          ),
        ),
      ),
      flexibleSpace: FlexibleSpaceBar(
        background: Stack(
          fit: StackFit.expand,
          children: [
            // Backdrop Image
            if (backdrop != null && backdrop.isNotEmpty)
              CachedNetworkImage(
                width: width,
                imageUrl: ApiConstance.imageUrl(backdrop),
                fit: BoxFit.cover,
                errorWidget: (context, url, error) => Container(
                  color: const Color(0xFF1B1B22),
                  child:
                      const Icon(Icons.movie, size: 64.0, color: Colors.white24),
                ),
              )
            else
              Container(
                color: const Color(0xFF1B1B22),
                child:
                    const Icon(Icons.movie, size: 64.0, color: Colors.white24),
              ),

            // Linear Gradient overlay for fade
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withValues(alpha: 0.5),
                    Colors.transparent,
                    Colors.black.withValues(alpha: 0.6),
                    const Color(0xFF101014),
                  ],
                  stops: const [0.0, 0.3, 0.7, 1.0],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DetailsInfo extends StatelessWidget {
  final MovieDetail details;

  const _DetailsInfo({required this.details});

  @override
  Widget build(BuildContext context) {
    final year =
        details.releaseDate.isEmpty ? '' : details.releaseDate.split('-')[0];
    final posterPath = details.posterPath ?? details.backdropPath;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header row with Poster thumbnail & Title/Info
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Poster Card
              if (posterPath != null && posterPath.isNotEmpty)
                Container(
                  width: 100.0,
                  height: 150.0,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10.0),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.5),
                        blurRadius: 8.0,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10.0),
                    child: CachedNetworkImage(
                      imageUrl: ApiConstance.imageUrl(posterPath),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              const SizedBox(width: 14.0),

              // Title, Year, Rating & Runtime
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      details.title,
                      style: GoogleFonts.poppins(
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                        height: 1.25,
                      ),
                    ),
                    const SizedBox(height: 10.0),
                    Wrap(
                      spacing: 8.0,
                      runSpacing: 8.0,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        if (year.isNotEmpty)
                          _InfoPill(
                            child: Text(
                              year,
                              style: const TextStyle(
                                fontSize: 12.0,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        if (details.voteAverage > 0)
                          _InfoPill(
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.star_rounded,
                                    color: Colors.amber, size: 16.0),
                                const SizedBox(width: 3.0),
                                Text(
                                  '${details.voteAverage.toStringAsFixed(1)}/10',
                                  style: const TextStyle(
                                    fontSize: 12.0,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        if (details.runtime > 0)
                          _InfoPill(
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.schedule,
                                    color: Colors.white70, size: 14.0),
                                const SizedBox(width: 3.0),
                                Text(
                                  _showDuration(details.runtime),
                                  style: const TextStyle(
                                    fontSize: 12.0,
                                    color: Colors.white70,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),

          // Genres Chips
          if (details.genres.isNotEmpty) ...[
            const SizedBox(height: 16.0),
            Wrap(
              spacing: 8.0,
              runSpacing: 8.0,
              children: details.genres
                  .map(
                    (genre) => Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10.0, vertical: 5.0),
                      decoration: BoxDecoration(
                        color: const Color(0xFF1B1B22),
                        borderRadius: BorderRadius.circular(16.0),
                        border: Border.all(
                          color: Colors.white12,
                          width: 1,
                        ),
                      ),
                      child: Text(
                        genre.name,
                        style: const TextStyle(
                          fontSize: 12.0,
                          color: Colors.white70,
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ],

          const SizedBox(height: 20.0),
          const _SectionTitle(title: 'Overview'),
          const SizedBox(height: 8.0),
          Text(
            details.overview.isEmpty
                ? 'No overview available.'
                : details.overview,
            style: const TextStyle(
              fontSize: 14.0,
              fontWeight: FontWeight.w400,
              height: 1.6,
              color: Colors.white70,
            ),
          ),
        ],
      ),
    );
  }

  String _showDuration(int runtime) {
    final int hours = runtime ~/ 60;
    final int minutes = runtime % 60;

    if (hours > 0) {
      return '${hours}h ${minutes}m';
    } else {
      return '${minutes}m';
    }
  }
}

class _InfoPill extends StatelessWidget {
  final Widget child;

  const _InfoPill({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 8.0),
      decoration: BoxDecoration(
        color: const Color(0xFF1B1B22),
        borderRadius: BorderRadius.circular(12.0),
        border: Border.all(color: Colors.white12, width: 1),
      ),
      child: child,
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;

  const _SectionTitle({required this.title});

  @override
  Widget build(BuildContext context) {
    const accent = Color(0xFFE50914);

    return Row(
      children: [
        Container(
          width: 4.0,
          height: 18.0,
          decoration: BoxDecoration(
            color: accent,
            borderRadius: BorderRadius.circular(2.0),
          ),
        ),
        const SizedBox(width: 8.0),
        Text(
          title,
          style: GoogleFonts.poppins(
            fontSize: 17,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
      ],
    );
  }
}
