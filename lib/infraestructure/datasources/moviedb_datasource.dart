import 'package:cinema_culture/config/constants/enviroment.dart';
import 'package:cinema_culture/domain/datasources/movie_datasource.dart';
import 'package:cinema_culture/domain/entities/movie.dart';
import 'package:cinema_culture/infraestructure/mappers/movie_mapper.dart';
import 'package:cinema_culture/infraestructure/models/moviesdb/moviedb_response.dart';
import 'package:cinema_culture/infraestructure/models/moviesdb/movie_details.dart';
import 'package:cinema_culture/infraestructure/models/moviesdb/movies_moviedb.dart';
import 'package:dio/dio.dart';

class MoviesdbDatasource extends MoviesDatasource {
  final dio = Dio(
      BaseOptions(baseUrl: 'https://api.themoviedb.org/3', queryParameters: {
    'api_key': Enviroment.theMovieDbKey,
    'language': 'es-Mx',
  }));

  Future<List<Movie>> _jsonToMovies(Map<String, dynamic> json) async {
    final movieDBResponse = MovieDbResponse.fromJson(json);

    final List<Movie> movies = movieDBResponse.results
        .where((moviedb) => moviedb.posterPath != 'no-poster')
        .map((moviedb) => MovieMapper.movieDBToEntity(moviedb))
        .toList();
    return movies;
  }

  @override
  Future<List<Movie>> getNowPlaying({int page = 1}) async {
    final response =
        await dio.get('/movie/now_playing', queryParameters: {'page': page});
    return _jsonToMovies(response.data);
  }

  @override
  Future<List<Movie>> getPopular({int page = 1}) async {
    final response = await dio.get('/movie/popular');
    return _jsonToMovies(response.data);
  }

  @override
  Future<List<Movie>> getUpComing({int page = 1}) async {
    final response = await dio.get('/movie/upcoming');
    return _jsonToMovies(response.data);
  }

  @override
  Future<List<Movie>> getTopRated({int page = 1}) async {
    final response = await dio.get('/movie/top_rated');
    return _jsonToMovies(response.data);
  }

  @override
  Future<Movie> getMovieById(String id) async {
    final response = await dio.get("/movie/$id");
    if (response.statusCode != 200) {
      throw Exception('Movie with id: $id is not found');
    }

    final movieDetails = MovieDetails.fromJson(response.data);
    final Movie movie = MovieMapper.movieDetailsToEntity(movieDetails);
    return movie;
  }
}
