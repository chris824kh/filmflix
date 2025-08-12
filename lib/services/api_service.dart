import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/movie_model.dart';
import '../models/movie_detail_model.dart';

class ApiService {
  static const String baseUrl = "https://movies-api.nomadcoders.workers.dev";
  static const String imageBaseUrl = "https://image.tmdb.org/t/p/w500";

  static Future<List<MovieModel>> _fetchMovies(String endpoint) async {
    List<MovieModel> movieInstances = [];
    final url = Uri.parse('$baseUrl/$endpoint');
    final response = await http.get(url);
    if (response.statusCode == 200) {
      final movies = jsonDecode(response.body)['results'];
      for (var movie in movies) {
        movieInstances.add(MovieModel.fromJson(movie));
      }
      return movieInstances;
    }
    throw Error();
  }

  static Future<List<MovieModel>> getPopularMovies() => _fetchMovies("popular");
  static Future<List<MovieModel>> getNowPlayingMovies() =>
      _fetchMovies("now-playing");
  static Future<List<MovieModel>> getComingSoonMovies() =>
      _fetchMovies("coming-soon");

  static Future<MovieDetailModel> getMovieById(int id) async {
    final url = Uri.parse('$baseUrl/movie?id=$id');
    final response = await http.get(url);
    if (response.statusCode == 200) {
      final movie = jsonDecode(response.body);
      return MovieDetailModel.fromJson(movie);
    }
    throw Error();
  }
}
