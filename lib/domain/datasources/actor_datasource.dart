import 'package:cinema_culture/domain/entities/actor.dart' show Actor;

abstract class ActorsDatasource {
  Future<List<Actor>> getActorsByMovie(String movieId);
}
