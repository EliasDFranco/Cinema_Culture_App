import 'package:cinema_culture/domain/datasources/actor_datasource.dart';
import 'package:cinema_culture/domain/entities/actor.dart';
import 'package:cinema_culture/domain/repositories/actors_repository.dart';

class ActorRepositoryImpl extends ActorsRepository {
  final ActorsDatasource datasource;
  ActorRepositoryImpl(this.datasource);

  @override
  Future<List<Actor>> getActorsByMovie(String movieId) {
    return datasource.getActorsByMovie(movieId);
  }
}
