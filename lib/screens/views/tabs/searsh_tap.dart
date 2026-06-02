import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:movies_app/models/List_movies.dart';
import 'package:movies_app/network/network_services.dart';
import 'package:movies_app/screens/widgets/network_movies_grid_view.dart';
import 'package:movies_app/screens/widgets/search/search_bar_widget.dart';

class SearshTap extends StatefulWidget {
  const SearshTap({super.key});

  @override
  State<SearshTap> createState() => _SearshTapState();
}

class _SearshTapState extends State<SearshTap> {
  final TextEditingController _searchController =
      TextEditingController(text: 'Marvel');
  late Future<ListMovies?> searchFuture;
  String selectedQuality = 'All';
  final List<String> qualities = ['All', '720p', '1080p', '2160p', '3D'];

  @override
  void initState() {
    super.initState();
    searchFuture = NetworkServices.searchMovies(
      query: _searchController.text,
      quality: selectedQuality,
    );
  }

  void _search() {
    setState(() {
      searchFuture = NetworkServices.searchMovies(
        query: _searchController.text,
        quality: selectedQuality,
      );
    });
  }

  void _onSearchChanged(String value) {
    _search();
  }

  void _onFilterTap() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          decoration: const BoxDecoration(
            color: Color(0xFF11131A),
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'فلتر البحث',
                style: Theme.of(context)
                    .textTheme
                    .titleLarge!
                    .copyWith(color: Colors.white),
              ),
              const SizedBox(height: 12),
              ...qualities.map((quality) {
                final isSelected = selectedQuality == quality;
                return ListTile(
                  title: Text(
                    quality,
                    style: TextStyle(
                      color: isSelected ? Colors.blueAccent : Colors.white,
                    ),
                  ),
                  trailing: isSelected
                      ? const Icon(Icons.check, color: Colors.blueAccent)
                      : null,
                  onTap: () {
                    Navigator.of(context).pop();
                    setState(() {
                      selectedQuality = quality;
                      _search();
                    });
                  },
                );
              }).toList(),
            ],
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SearchBarWidget(
          controller: _searchController,
          hintText: 'Search movies',
          onChanged: _onSearchChanged,
          onFilterTap: _onFilterTap,
        ),
        const Gap(20),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: Text(
            'Quality: $selectedQuality',
            style: const TextStyle(color: Colors.white70),
          ),
        ),
        const Gap(12),
        Expanded(
          child: FutureBuilder<ListMovies?>(
            future: searchFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }
              if (snapshot.hasError) {
                return const Center(child: Text('حدث خطأ، حاول مرة أخرى'));
              }

              final movies = snapshot.data?.data?.movies ?? [];
              if (movies.isEmpty) {
                return const Center(child: Text('لا توجد نتائج'));
              }

              return NetworkMoviesGridView(movies: movies);
            },
          ),
        ),
      ],
    );
  }
}
