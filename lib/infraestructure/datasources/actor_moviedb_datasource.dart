import 'package:cinema_culture/config/constants/enviroment.dart';
import 'package:cinema_culture/domain/datasources/actor_datasource.dart';
import 'package:cinema_culture/domain/entities/actor.dart';
import 'package:cinema_culture/infraestructure/mappers/actor_mapper.dart';
import 'package:cinema_culture/infraestructure/models/moviesdb/credits_response.dart';
import 'package:dio/dio.dart';

class ActorMovieDbDatasource extends ActorsDatasource {
  final dio = Dio(
    BaseOptions(
      baseUrl: "https://api.themoviedb.org/3",
      queryParameters: {
        "api_key": Enviroment.theMovieDbKey,
        "language": "es-MX",
      },
    ),
  );

  @override
  Future<List<Actor>> getActorsByMovie(String movieId) async {
    final response = await dio.get("/movie/$movieId/credits");

    final castResponse = CreditsResponse.fromJson(response.data);

    List<Actor> actors = castResponse.cast
        .map(
          (cast) => ActorMapper.castToEntity(cast),
        )
        .toList();
    return actors;
  }
}
