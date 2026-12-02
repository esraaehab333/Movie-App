import 'package:animate_do/animate_do.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:move_app/core/services/services_locator.dart';
import 'package:move_app/core/utils/app_colors.dart';
import 'package:move_app/core/utils/app_constances.dart';
import 'package:move_app/core/utils/enum.dart';
import 'package:move_app/tv/domain/entities/tv_detail.dart';
import 'package:move_app/tv/presentation/controller/tv_details_bloc.dart';
import 'package:move_app/tv/presentation/controller/tv_details_event.dart';
import 'package:move_app/tv/presentation/controller/tv_details_state.dart';
import 'package:shimmer/shimmer.dart';

class TvDetailScreen extends StatelessWidget {
  final int id;

  const TvDetailScreen({super.key, required this.id});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<TvDetailsBloc>()
        ..add(GetTvDetailsEvent(id))
        ..add(GetTvRecommendationsEvent(id)),
      lazy: false,
      child: const Scaffold(
        backgroundColor: AppColors.primaryBg,
        body: TvDetailContent(),
      ),
    );
  }
}

class TvDetailContent extends StatelessWidget {
  const TvDetailContent({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TvDetailsBloc, TvDetailsState>(
      builder: (context, state) {
        switch (state.tvDetailState) {
          case RequestState.loading:
            return const Center(
              child: CircularProgressIndicator(color: AppColors.primaryAccent),
            );
          case RequestState.loaded:
            final details = state.tvDetail!;
            return CustomScrollView(
              physics: const BouncingScrollPhysics(),
              slivers: [
                _TvDetailsAppBar(details: details),
                SliverToBoxAdapter(
                  child: FadeInUp(
                    from: 20,
                    duration: const Duration(milliseconds: 500),
                    child: _TvDetailsInfo(details: details),
                  ),
                ),
                const SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(16.0, 24.0, 16.0, 12.0),
                    child: _SectionTitle(title: 'More Like This'),
                  ),
                ),
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(16.0, 0.0, 16.0, 80.0),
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
                      state.tvDetailMessage,
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: AppColors.textMuted),
                    ),
                    const SizedBox(height: 16.0),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryAccent,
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
    return BlocBuilder<TvDetailsBloc, TvDetailsState>(
      builder: (context, state) {
        if (state.recommendationsState == RequestState.loading) {
          return SliverGrid(
            delegate: SliverChildBuilderDelegate(
              (context, index) => Shimmer.fromColors(
                baseColor: AppColors.shimmerBase,
                highlightColor: AppColors.shimmerHighlight,
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.black,
                    borderRadius: BorderRadius.circular(16.0),
                  ),
                ),
              ),
              childCount: 6,
            ),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              mainAxisSpacing: 12.0,
              crossAxisSpacing: 12.0,
              childAspectRatio: 0.67,
              crossAxisCount: 3,
            ),
          );
        }

        if (state.recommendations.isEmpty) {
          return const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 20.0),
              child: Text(
                'No recommendations found.',
                style: TextStyle(color: AppColors.textSubtle),
              ),
            ),
          );
        }

        return SliverGrid(
          delegate: SliverChildBuilderDelegate(
            (context, index) {
              final recommendation = state.recommendations[index];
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
                            TvDetailScreen(id: recommendation.id),
                      ),
                    );
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16.0),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.3),
                          blurRadius: 4.0,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16.0),
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          (posterPath == null || posterPath.isEmpty)
                              ? Container(
                                  color: AppColors.shimmerBase,
                                  child: const Center(
                                    child: Icon(Icons.tv,
                                        color: Colors.white24, size: 30),
                                  ),
                                )
                              : CachedNetworkImage(
                                  imageUrl: ApiConstance.imageUrl(posterPath),
                                  fit: BoxFit.cover,
                                  placeholder: (context, url) =>
                                      Shimmer.fromColors(
                                    baseColor: AppColors.shimmerBase,
                                    highlightColor: AppColors.shimmerHighlight,
                                    child: Container(color: Colors.black),
                                  ),
                                  errorWidget: (context, url, error) =>
                                      Container(
                                    color: AppColors.shimmerBase,
                                    child: const Icon(Icons.broken_image,
                                        color: Colors.white24),
                                  ),
                                ),
                          if (recommendation.voteAverage > 0)
                            Positioned(
                              top: 6,
                              right: 6,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 6, vertical: 3),
                                decoration: BoxDecoration(
                                  color: Colors.black.withValues(alpha: 0.75),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const Icon(Icons.star_rounded,
                                        color: AppColors.gold, size: 11),
                                    const SizedBox(width: 2),
                                    Text(
                                      recommendation.voteAverage
                                          .toStringAsFixed(1),
                                      style: const TextStyle(
                                        color: AppColors.textWhite,
                                        fontSize: 10,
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
            childCount: state.recommendations.length,
          ),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            mainAxisSpacing: 12.0,
            crossAxisSpacing: 12.0,
            childAspectRatio: 0.67,
            crossAxisCount: 3,
          ),
        );
      },
    );
  }
}

class _TvDetailsAppBar extends StatefulWidget {
  final TvDetail details;

  const _TvDetailsAppBar({required this.details});

  @override
  State<_TvDetailsAppBar> createState() => _TvDetailsAppBarState();
}

class _TvDetailsAppBarState extends State<_TvDetailsAppBar> {
  bool _isSaved = false;

  @override
  Widget build(BuildContext context) {
    final backdrop = widget.details.backdropPath ?? widget.details.posterPath;
    final width = MediaQuery.of(context).size.width;

    return SliverAppBar(
      pinned: true,
      expandedHeight: 320.0,
      backgroundColor: AppColors.primaryBg,
      elevation: 0,
      leading: Padding(
        padding: const EdgeInsets.all(8.0),
        child: CircleAvatar(
          backgroundColor: AppColors.cardBg.withValues(alpha: 0.8),
          child: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new_rounded,
                color: AppColors.textWhite, size: 18),
            onPressed: () => Navigator.pop(context),
          ),
        ),
      ),
      actions: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: CircleAvatar(
            backgroundColor: AppColors.cardBg.withValues(alpha: 0.8),
            child: IconButton(
              icon: Icon(
                _isSaved
                    ? Icons.bookmark_rounded
                    : Icons.bookmark_outline_rounded,
                color: _isSaved ? AppColors.primaryAccent : AppColors.textWhite,
                size: 20,
              ),
              onPressed: () {
                setState(() {
                  _isSaved = !_isSaved;
                });
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(_isSaved
                        ? 'Added to Saved list'
                        : 'Removed from Saved list'),
                    duration: const Duration(seconds: 1),
                  ),
                );
              },
            ),
          ),
        ),
      ],
      flexibleSpace: FlexibleSpaceBar(
        background: Stack(
          fit: StackFit.expand,
          children: [
            if (backdrop != null && backdrop.isNotEmpty)
              CachedNetworkImage(
                width: width,
                imageUrl: ApiConstance.imageUrl(backdrop),
                fit: BoxFit.cover,
                errorWidget: (context, url, error) => Container(
                  color: AppColors.shimmerBase,
                  child: const Icon(Icons.tv, size: 64.0, color: Colors.white24),
                ),
              )
            else
              Container(
                color: AppColors.shimmerBase,
                child: const Icon(Icons.tv, size: 64.0, color: Colors.white24),
              ),

            Center(
              child: Container(
                width: 64,
                height: 64,
                decoration: const BoxDecoration(
                  color: AppColors.primaryAccent,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.play_arrow_rounded,
                  color: AppColors.textWhite,
                  size: 36,
                ),
              ),
            ),

            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withValues(alpha: 0.4),
                    Colors.transparent,
                    Colors.black.withValues(alpha: 0.6),
                    AppColors.primaryBg,
                  ],
                  stops: const [0.0, 0.35, 0.75, 1.0],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TvDetailsInfo extends StatelessWidget {
  final TvDetail details;

  const _TvDetailsInfo({required this.details});

  @override
  Widget build(BuildContext context) {
    final year = details.firstAirDate.isEmpty
        ? ''
        : details.firstAirDate.split('-')[0];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            details.name,
            style: GoogleFonts.poppins(
              fontSize: 28,
              fontWeight: FontWeight.w700,
              color: AppColors.textWhite,
              height: 1.2,
            ),
          ),
          const SizedBox(height: 8.0),

          Row(
            children: [
              if (details.voteAverage > 0) ...[
                const Icon(Icons.star_rounded,
                    color: AppColors.gold, size: 18),
                const SizedBox(width: 4),
                Text(
                  details.voteAverage.toStringAsFixed(1),
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: AppColors.gold,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  '·',
                  style: TextStyle(
                    color: AppColors.textFaded,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(width: 8),
              ],
              if (year.isNotEmpty) ...[
                Text(
                  year,
                  style: TextStyle(
                    fontSize: 14,
                    color: AppColors.textMuted,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  '·',
                  style: TextStyle(
                    color: AppColors.textFaded,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(width: 8),
              ],
              if (details.numberOfSeasons > 0)
                Text(
                  '${details.numberOfSeasons} ${details.numberOfSeasons == 1 ? 'Season' : 'Seasons'}',
                  style: TextStyle(
                    fontSize: 14,
                    color: AppColors.textMuted,
                    fontWeight: FontWeight.w500,
                  ),
                ),
            ],
          ),
          const SizedBox(height: 16.0),

          if (details.genres.isNotEmpty)
            Wrap(
              spacing: 10.0,
              runSpacing: 10.0,
              children: details.genres
                  .map(
                    (genre) => Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16.0, vertical: 8.0),
                      decoration: BoxDecoration(
                        color: AppColors.cardBg,
                        borderRadius: BorderRadius.circular(20.0),
                      ),
                      child: Text(
                        genre.name,
                        style: TextStyle(
                          fontSize: 13.0,
                          fontWeight: FontWeight.w500,
                          color: AppColors.textMuted,
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
          const SizedBox(height: 20.0),

          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryAccent,
                    foregroundColor: AppColors.textWhite,
                    padding: const EdgeInsets.symmetric(vertical: 14.0),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(24.0),
                    ),
                    elevation: 0,
                  ),
                  icon: const Icon(Icons.play_arrow_rounded, size: 20),
                  label: Text(
                    'Watch trailer',
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12.0),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.cardBg,
                    foregroundColor: AppColors.textWhite,
                    padding: const EdgeInsets.symmetric(vertical: 14.0),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(24.0),
                    ),
                    elevation: 0,
                  ),
                  icon: const Icon(Icons.add_rounded, size: 20),
                  label: Text(
                    'Add to list',
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24.0),

          Text(
            'Overview',
            style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: AppColors.textWhite,
            ),
          ),
          const SizedBox(height: 8.0),
          Text(
            details.overview.isEmpty
                ? 'No overview available.'
                : details.overview,
            style: TextStyle(
              fontSize: 14.0,
              fontWeight: FontWeight.w400,
              height: 1.6,
              color: AppColors.textMuted,
            ),
          ),
          const SizedBox(height: 24.0),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Cast',
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textWhite,
                ),
              ),
              GestureDetector(
                onTap: () {},
                child: Text(
                  'View all',
                  style: GoogleFonts.poppins(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primaryAccent,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14.0),

          SizedBox(
            height: 90,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: const [
                _CastAvatarItem(
                  name: 'Lena Voss',
                  initials: 'LV',
                  color: AppColors.castAvatar1,
                ),
                SizedBox(width: 16),
                _CastAvatarItem(
                  name: 'Omar Haddad',
                  initials: 'OH',
                  color: AppColors.castAvatar2,
                ),
                SizedBox(width: 16),
                _CastAvatarItem(
                  name: 'Mira Chen',
                  initials: 'MC',
                  color: AppColors.castAvatar3,
                ),
                SizedBox(width: 16),
                _CastAvatarItem(
                  name: 'Tom Ellery',
                  initials: 'TE',
                  color: AppColors.castAvatar4,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CastAvatarItem extends StatelessWidget {
  final String name;
  final String initials;
  final Color color;

  const _CastAvatarItem({
    required this.name,
    required this.initials,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(
          radius: 28,
          backgroundColor: color,
          child: Text(
            initials,
            style: GoogleFonts.poppins(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: AppColors.textWhite,
            ),
          ),
        ),
        const SizedBox(height: 6),
        SizedBox(
          width: 70,
          child: Text(
            name,
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 12,
              color: AppColors.textMuted,
            ),
          ),
        ),
      ],
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;

  const _SectionTitle({required this.title});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 4.0,
          height: 18.0,
          decoration: BoxDecoration(
            color: AppColors.primaryAccent,
            borderRadius: BorderRadius.circular(2.0),
          ),
        ),
        const SizedBox(width: 8.0),
        Text(
          title,
          style: GoogleFonts.poppins(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: AppColors.textWhite,
          ),
        ),
      ],
    );
  }
}
