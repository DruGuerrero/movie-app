import '../models/movie.dart';
import '../models/search_result.dart';
import '../services/tmdb_service.dart';

class MovieRepository {
  final TMDBService _tmdbService;

  MovieRepository(this._tmdbService);

  Future<SearchResult> searchMovies({
    required String query,
    int page = 1,
  }) async {
    return await _tmdbService.searchMovies(
      query: query,
      page: page,
    );
  }

  Future<Movie> getMovieDetails(int movieId) async {
    return await _tmdbService.getMovieDetails(movieId);
  }
}
