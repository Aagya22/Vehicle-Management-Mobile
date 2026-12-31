import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Saved on the device. Put a FavoritesRepository behind this when the API exists.
class FavoritesCubit extends Cubit<Set<String>> {
  FavoritesCubit() : super(const {}) {
    _load();
  }
  static const _key = 'favorites';
  bool _changed = false;

  Future<void> _load() async {
    final saved = (await SharedPreferences.getInstance()).getStringList(_key);
    if (saved != null && !_changed && !isClosed) emit(saved.toSet());
  }

  Future<void> toggle(String id) async {
    _changed = true;
    emit(state.contains(id) ? ({...state}..remove(id)) : {...state, id});
    await (await SharedPreferences.getInstance()).setStringList(
      _key,
      state.toList(),
    );
  }
}
