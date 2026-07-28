// Read only provider
// This repository is immutable
import 'package:cinema_culture/infraestructure/datasources/actor_moviedb_datasource.dart';
import 'package:cinema_culture/infraestructure/repositories/actor_repository_impl.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final actorsRepositoryProvider = Provider(
  (ref) {
    return ActorRepositoryImpl(
      ActorMovieDbDatasource(),
    );
  },
);
