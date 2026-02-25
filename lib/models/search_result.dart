import 'movie.dart';

class SearchResult {
  final List<Movie> movies;
  final int totalPages;
  final int currentPage;

  SearchResult({
    required this.movies,
    required this.totalPages,
    required this.currentPage,
  });
}
