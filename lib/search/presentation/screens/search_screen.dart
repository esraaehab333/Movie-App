import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:move_app/core/utils/app_colors.dart';
import 'package:move_app/movies/presentation/screens/movie_detail_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  int _selectedFilterIndex = 0;
  final List<String> _filters = ['All', 'Movies', 'TV', 'People'];

  final List<Map<String, dynamic>> _sampleResults = [
    {
      'id': 1,
      'title': 'Last Signal',
      'type': 'Movie',
      'year': '2026',
      'genre': 'Sci-Fi',
      'rating': 8.1,
      'color': const Color(0xFF1B4941),
    },
    {
      'id': 2,
      'title': 'Signal Fires',
      'type': 'TV series',
      'year': '2024',
      'genre': 'Drama',
      'rating': 7.6,
      'color': const Color(0xFF7A2938),
    },
    {
      'id': 3,
      'title': 'Dead Air Signal',
      'type': 'Movie',
      'year': '2022',
      'genre': 'Thriller',
      'rating': 6.9,
      'color': const Color(0xFF28406F),
    },
    {
      'id': 4,
      'title': 'Signal to Noise',
      'type': 'Movie',
      'year': '2019',
      'genre': 'Comedy',
      'rating': 6.4,
      'color': const Color(0xFF9E651D),
    },
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final query = _searchController.text.trim();
    final results = query.isEmpty
        ? _sampleResults
        : _sampleResults
            .where((item) =>
                item['title'].toString().toLowerCase().contains(query.toLowerCase()))
            .toList();

    return Scaffold(
      backgroundColor: AppColors.primaryBg,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Screen Title
              Text(
                'Search',
                style: GoogleFonts.poppins(
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textWhite,
                ),
              ),
              const SizedBox(height: 16.0),

              // Search Input Box
              Container(
                decoration: BoxDecoration(
                  color: AppColors.cardBg,
                  borderRadius: BorderRadius.circular(24.0),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: TextField(
                  controller: _searchController,
                  style: const TextStyle(color: AppColors.textWhite, fontSize: 15.0),
                  onChanged: (_) => setState(() {}),
                  decoration: InputDecoration(
                    icon: const Icon(Icons.search_rounded, color: Colors.white54),
                    hintText: 'signal',
                    hintStyle: const TextStyle(color: AppColors.textFaded),
                    border: InputBorder.none,
                    suffixIcon: _searchController.text.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.close_rounded,
                                color: Colors.white54, size: 20),
                            onPressed: () {
                              _searchController.clear();
                              setState(() {});
                            },
                          )
                        : null,
                  ),
                ),
              ),
              const SizedBox(height: 16.0),

              // Filter Chips Row
              SizedBox(
                height: 38.0,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: _filters.length,
                  separatorBuilder: (context, index) => const SizedBox(width: 10.0),
                  itemBuilder: (context, index) {
                    final isSelected = _selectedFilterIndex == index;
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          _selectedFilterIndex = index;
                        });
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 20.0, vertical: 8.0),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? AppColors.primaryAccent
                              : AppColors.cardBg,
                          borderRadius: BorderRadius.circular(20.0),
                        ),
                        child: Text(
                          _filters[index],
                          style: TextStyle(
                            color: isSelected
                                ? AppColors.textWhite
                                : AppColors.textMuted,
                            fontWeight:
                                isSelected ? FontWeight.w600 : FontWeight.w400,
                            fontSize: 13.0,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 20.0),

              // Results Count Header
              Text(
                '${results.length} results for "${query.isEmpty ? 'signal' : query}"',
                style: TextStyle(
                  fontSize: 13.0,
                  color: AppColors.textSubtle,
                ),
              ),
              const SizedBox(height: 16.0),

              // Results List
              Expanded(
                child: results.isEmpty
                    ? Center(
                        child: Text(
                          'No results found',
                          style: TextStyle(color: AppColors.textFaded),
                        ),
                      )
                    : ListView.separated(
                        physics: const BouncingScrollPhysics(),
                        itemCount: results.length,
                        separatorBuilder: (context, index) =>
                            const SizedBox(height: 16.0),
                        itemBuilder: (context, index) {
                          final item = results[index];
                          return GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      MovieDetailScreen(id: item['id']),
                                ),
                              );
                            },
                            child: Row(
                              children: [
                                // Thumbnail Card
                                Container(
                                  width: 72.0,
                                  height: 96.0,
                                  decoration: BoxDecoration(
                                    color: item['color'] as Color,
                                    borderRadius: BorderRadius.circular(16.0),
                                  ),
                                ),
                                const SizedBox(width: 16.0),

                                // Title & Subtitle Info
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        item['title'],
                                        style: GoogleFonts.poppins(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600,
                                          color: AppColors.textWhite,
                                        ),
                                      ),
                                      const SizedBox(height: 4.0),
                                      Text(
                                        '${item['type']} · ${item['year']} · ${item['genre']}',
                                        style: TextStyle(
                                          fontSize: 12.0,
                                          color: AppColors.textSubtle,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                                // Rating Badge
                                Row(
                                  children: [
                                    const Icon(
                                      Icons.star_rounded,
                                      color: AppColors.gold,
                                      size: 16,
                                    ),
                                    const SizedBox(width: 4.0),
                                    Text(
                                      '${item['rating']}',
                                      style: GoogleFonts.poppins(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.gold,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
