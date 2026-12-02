import 'package:animate_do/animate_do.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:move_app/core/utils/app_colors.dart';
import 'package:move_app/core/utils/app_constances.dart';
import 'package:move_app/movies/domain/entities/movie.dart';
import 'package:move_app/movies/presentation/screens/movie_detail_screen.dart';
import 'package:shimmer/shimmer.dart';

class MovieHorizontalList extends StatelessWidget {
  final List<Movie> movies;

  const MovieHorizontalList({super.key, required this.movies});

  @override
  Widget build(BuildContext context) {
    if (movies.isEmpty) {
      return const SizedBox(
        height: 245.0,
        child: Center(
          child: Text(
            'No movies found.',
            style: TextStyle(color: AppColors.textSubtle),
          ),
        ),
      );
    }

    return FadeIn(
      duration: const Duration(milliseconds: 500),
      child: SizedBox(
        height: 245.0,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          itemCount: movies.length,
          itemBuilder: (context, index) {
            final movie = movies[index];
            return _MovieCard(movie: movie);
          },
        ),
      ),
    );
  }
}

class _MovieCard extends StatelessWidget {
  final Movie movie;

  const _MovieCard({required this.movie});

  @override
  Widget build(BuildContext context) {
    final posterPath = movie.posterPath ?? movie.backdropPath;
    final year = movie.releaseDate.isEmpty
        ? ''
        : movie.releaseDate.split('-')[0];

    return Container(
      width: 130.0,
      margin: const EdgeInsets.only(right: 14.0),
      child: InkWell(
        borderRadius: BorderRadius.circular(16.0),
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => MovieDetailScreen(id: movie.id),
            ),
          );
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Poster Image Container
            Stack(
              children: [
                Container(
                  height: 190.0,
                  width: 130.0,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16.0),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.4),
                        blurRadius: 6.0,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16.0),
                    child: (posterPath != null && posterPath.isNotEmpty)
                        ? CachedNetworkImage(
                            imageUrl: ApiConstance.imageUrl(posterPath),
                            fit: BoxFit.cover,
                            placeholder: (context, url) => Shimmer.fromColors(
                              baseColor: AppColors.shimmerBase,
                              highlightColor: AppColors.shimmerHighlight,
                              child: Container(color: Colors.black),
                            ),
                            errorWidget: (context, url, error) => Container(
                              color: AppColors.shimmerBase,
                              child: const Icon(Icons.broken_image,
                                  color: Colors.white24),
                            ),
                          )
                        : Container(
                            color: AppColors.shimmerBase,
                            child: const Center(
                              child: Icon(Icons.movie,
                                  color: Colors.white24, size: 36),
                            ),
                          ),
                  ),
                ),

                // Rating Overlay Pill
                if (movie.voteAverage > 0)
                  Positioned(
                    top: 8.0,
                    right: 8.0,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 6.0, vertical: 2.0),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.75),
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.star_rounded,
                              color: AppColors.gold, size: 12.0),
                          const SizedBox(width: 2.0),
                          Text(
                            movie.voteAverage.toStringAsFixed(1),
                            style: const TextStyle(
                              color: AppColors.textWhite,
                              fontSize: 10.0,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 8.0),

            // Movie Title
            Text(
              movie.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: AppColors.textWhite,
                fontSize: 13.0,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 2.0),

            // Movie Year
            if (year.isNotEmpty)
              Text(
                year,
                style: const TextStyle(
                  color: AppColors.textSubtle,
                  fontSize: 11.0,
                  fontWeight: FontWeight.w400,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class MovieSectionLoading extends StatelessWidget {
  const MovieSectionLoading({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 245.0,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        physics: const NeverScrollableScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        itemCount: 5,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.only(right: 14.0),
            child: Shimmer.fromColors(
              baseColor: AppColors.shimmerBase,
              highlightColor: AppColors.shimmerHighlight,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 190.0,
                    width: 130.0,
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(16.0),
                    ),
                  ),
                  const SizedBox(height: 8.0),
                  Container(
                    height: 12.0,
                    width: 100.0,
                    color: Colors.black,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class MovieSectionError extends StatelessWidget {
  final String message;

  const MovieSectionError({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 200.0,
      child: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.wifi_off_rounded,
                  color: AppColors.textFaded, size: 36.0),
              const SizedBox(height: 8.0),
              Text(
                message,
                textAlign: TextAlign.center,
                style: const TextStyle(color: AppColors.textMuted),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
