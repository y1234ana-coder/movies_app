import 'package:movies_app/common/gen/assets.gen.dart';

class MockMovieItem {
  final String title;
  final String imagePath;
  final double rating;

  MockMovieItem({
    required this.title,
    required this.imagePath,
    required this.rating,
  });
}

class MockMoviesData {
  static const List<String> browseCategories = [
    'Action',
    'Adventure',
    'Animation',
    'Biography',
    'Comedy',
    'Crime',
  ];

  static final List<MockMovieItem> searchResults = [
    MockMovieItem(
      title: 'Black Widow',
      imagePath: Assets.images.gamer1.path,
      rating: 7.7,
    ),
    MockMovieItem(
      title: 'Captain America',
      imagePath: Assets.images.gamer2.path,
      rating: 7.7,
    ),
    MockMovieItem(
      title: 'Iron Man 3',
      imagePath: Assets.images.gamer3.path,
      rating: 7.7,
    ),
    MockMovieItem(
      title: 'Civil War',
      imagePath: Assets.images.gamer1.path,
      rating: 7.7,
    ),
    MockMovieItem(
      title: 'Avengers',
      imagePath: Assets.images.gamer2.path,
      rating: 7.7,
    ),
    MockMovieItem(
      title: 'Doctor Strange',
      imagePath: Assets.images.gamer3.path,
      rating: 7.7,
    ),
  ];

  static final List<MockMovieItem> browseResults = [
    MockMovieItem(
      title: 'Black Widow',
      imagePath: Assets.images.gamer1.path,
      rating: 7.7,
    ),
    MockMovieItem(
      title: 'Joker',
      imagePath: Assets.images.gamer2.path,
      rating: 7.7,
    ),
    MockMovieItem(
      title: 'Iron Man 3',
      imagePath: Assets.images.gamer3.path,
      rating: 7.7,
    ),
    MockMovieItem(
      title: 'Civil War',
      imagePath: Assets.images.gamer1.path,
      rating: 7.7,
    ),
    MockMovieItem(
      title: 'Avengers',
      imagePath: Assets.images.gamer2.path,
      rating: 7.7,
    ),
    MockMovieItem(
      title: 'Doctor Strange',
      imagePath: Assets.images.gamer3.path,
      rating: 7.7,
    ),
  ];
}
