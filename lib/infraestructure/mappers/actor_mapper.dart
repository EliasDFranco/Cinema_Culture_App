import 'package:cinema_culture/domain/entities/actor.dart';
import 'package:cinema_culture/infraestructure/models/moviesdb/credits_response.dart';

class ActorMapper {
  static Actor castToEntity(Cast cast) => Actor(
        id: cast.id,
        name: cast.name,
        profilePath: cast.profilePath != null
            ? "https://image.tmdb.org/t/p/w500${cast.profilePath}"
            : "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTCj1JjEMlgdIcu7uGBuqpkQHjiS-l75fWCp7agvTu-hg&s&ec=121507568",
        character: cast.character,
      );
}
