import 'package:cinema_culture/domain/entities/actor.dart' show Actor;

abstract class ActorsRepository {
  Future<List<Actor>> getActorsByMovie(String movieId);
}
