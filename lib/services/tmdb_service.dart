import 'package:http/http.dart' as http;
import 'package:mindful_app/config/secrets.dart';
import 'dart:convert';
import '../models/movie.dart';
import '../models/search_result.dart';

class TMDBService {
  static const String _baseUrl = 'https://api.themoviedb.org/3';
  static const String _apiKey = Secrets.tmdbApiKey; // Replace with your API key
  static const String _imageBaseUrl = 'https://image.tmdb.org/t/p/w500';

  Future<SearchResult> searchMovies({
    required String query,
    int page = 1,
  }) async {
    try {
      final response = await http.get(
        Uri.parse('$_baseUrl/search/movie').replace(
          queryParameters: {
            'api_key': _apiKey,
            'query': query,
            'page': page.toString(),
          },
        ),
      );

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);
        final List<dynamic> results = json['results'] ?? [];

        final movies = results.map((movie) => Movie.fromJson(movie)).toList();

        return SearchResult(
          movies: movies,
          totalPages: json['total_pages'] ?? 1,
          currentPage: json['page'] ?? 1,
        );
      } else {
        throw Exception('Failed to search movies');
      }
    } catch (e) {
      throw Exception('Error searching movies: $e');
    }
  }

  Future<Movie> getMovieDetails(int movieId) async {
    try {
      final response = await http.get(
        Uri.parse('$_baseUrl/movie/$movieId').replace(
          queryParameters: {
            'api_key': _apiKey,
          },
        ),
      );

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);
        final movie = Movie.fromJson(json);
        return movie;
      } else {
        throw Exception('Failed to fetch movie details');
      }
    } catch (e) {
      throw Exception('Error fetching movie details: $e');
    }
  }

  static String getImageUrl(String? path) {
    if (path == null || path.isEmpty) {
      return '';
    }
    return '$_imageBaseUrl$path';
  }
}
