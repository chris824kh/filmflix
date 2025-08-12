class MovieDetailModel {
  final String title, posterPath, overview;
  final int id;
  final List<String> genres;
  final double voteAverage;

  MovieDetailModel.fromJson(Map<String, dynamic> json)
    : title = json['title'],
      posterPath = json['poster_path'],
      overview = json['overview'],
      id = json['id'],
      genres = (json['genres'] as List)
          .map((genre) => genre['name'] as String)
          .toList(),
      voteAverage = json['vote_average'];
}
