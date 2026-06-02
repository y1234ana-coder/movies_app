import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:movies_app/common/data/mock_movies_data.dart';
import 'package:movies_app/models/List_movies.dart';
import 'package:movies_app/network/network_services.dart';
import 'package:movies_app/screens/widgets/browse/category_chip_bar.dart';
import 'package:movies_app/screens/widgets/network_movies_grid_view.dart';

class ExplorTap extends StatefulWidget {
  const ExplorTap({super.key});

  @override
  State<ExplorTap> createState() => _ExplorTapState();
}

class _ExplorTapState extends State<ExplorTap> {
  int _selectedCategoryIndex = 0;
  late Future<ListMovies?> browseFuture;

  @override
  void initState() {
    super.initState();
    browseFuture = NetworkServices.getMoviesByGenre(
      MockMoviesData.browseCategories[_selectedCategoryIndex],
    );
  }

  void _onCategorySelected(int index) {
    setState(() {
      _selectedCategoryIndex = index;
      browseFuture = NetworkServices.getMoviesByGenre(
        MockMoviesData.browseCategories[index],
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        CategoryChipBar(
          categories: MockMoviesData.browseCategories,
          selectedIndex: _selectedCategoryIndex,
          onSelected: _onCategorySelected,
        ),
        const Gap(20),
        Expanded(
          child: FutureBuilder<ListMovies?>(
            future: browseFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }
              if (snapshot.hasError) {
                return const Center(child: Text('حدث خطأ في التحميل'));
              }

              final movies = snapshot.data?.data?.movies ?? [];
              if (movies.isEmpty) {
                return const Center(child: Text('لا توجد أفلام لهذا التصنيف'));
              }

              return NetworkMoviesGridView(movies: movies);
            },
          ),
        ),
      ],
    );
  }
}
