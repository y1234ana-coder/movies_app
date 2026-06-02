import 'package:dio/dio.dart';
import 'package:movies_app/models/MovieDetails.dart' as details;
import 'package:movies_app/models/movieSuggestions.dart' as suggestions;
import 'package:movies_app/network/endpoints.dart';
import 'package:movies_app/models/List_movies.dart';

class NetworkServices {
  static final Dio _dio = Dio(BaseOptions(baseUrl: Endpoints.baseUrl));
  static Future<ListMovies?> getListMovies(String quality) async {
    try {
      Response response = await _dio.get(
        Endpoints.listMovies,
        queryParameters: {
          "quality": quality,
          "limit": 30,
        },
      );

      if (response.statusCode == 200 &&
          response.data["status"].toString().toLowerCase() == "ok") {
        return ListMovies.fromJson(response.data);
      }

      return null;
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  static Future<ListMovies?> searchMovies({
    required String query,
    String? quality,
    int page = 1,
  }) async {
    try {
      final Map<String, dynamic> queryParameters = {
        "limit": 30,
        "page": page,
      };

      if (query.trim().isNotEmpty) {
        queryParameters["query_term"] = query.trim();
      }
      if (quality != null && quality.isNotEmpty && quality.toLowerCase() != 'all') {
        queryParameters["quality"] = quality;
      }

      Response response = await _dio.get(
        Endpoints.listMovies,
        queryParameters: queryParameters,
      );

      if (response.statusCode == 200 &&
          response.data["status"].toString().toLowerCase() == "ok") {
        return ListMovies.fromJson(response.data);
      }

      return null;
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  static Future<ListMovies?> getMoviesByGenre(String genre,
      {int page = 1}) async {
    try {
      Response response = await _dio.get(
        Endpoints.listMovies,
        queryParameters: {
          "genre": genre,
          "limit": 30,
          "page": page,
        },
      );

      if (response.statusCode == 200 &&
          response.data["status"].toString().toLowerCase() == "ok") {
        return ListMovies.fromJson(response.data);
      }

      return null;
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  static Future<details.MovieDetails?> getMovieDetails(int id) async {
try {
      Response  response = await _dio.get(
        Endpoints.movieDetails,
        queryParameters: {"movie_id": id,"with_images":true,"with_cast":true},
      );

      if (response.statusCode == 200 &&
          response.data["status"].toString().toLowerCase() == "ok") {
        return details.MovieDetails.fromJson(response.data);
      }

      return null;
    } catch (e) {
      throw Exception(e.toString());
    }

  }
  static Future<suggestions.MovieSuggestions?> getMovieSuggestions(int id)async {

    
      Response  response = await _dio.get(
        Endpoints.movieSuggestions,
        queryParameters: {"movie_id": id,},
      );

      if (response.statusCode == 200 &&
          response.data["status"].toString().toLowerCase() == "ok") {
        return suggestions.MovieSuggestions.fromJson(response.data);
      }
      return null;

  

  }
  static getMovieParentalGuides() {}
}
