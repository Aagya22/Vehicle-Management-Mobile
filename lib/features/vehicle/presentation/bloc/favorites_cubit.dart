import 'package:flutter_bloc/flutter_bloc.dart';

/// In memory for now. Put a FavoritesRepository behind this when the API exists.
class FavoritesCubit extends Cubit<Set<String>> {
  FavoritesCubit() : super(const {});

  void toggle(String id) =>
      emit(state.contains(id) ? ({...state}..remove(id)) : {...state, id});
}
