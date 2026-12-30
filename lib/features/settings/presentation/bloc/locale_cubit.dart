import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// The language picked in Settings. Null means follow AppSettingsCubit.
class LocaleCubit extends Cubit<Locale?> {
  LocaleCubit() : super(null) {
    _load();
  }
  static const _key = 'language';

  Future<void> _load() async {
    final code = (await SharedPreferences.getInstance()).getString(_key);
    if (code != null && state == null && !isClosed) emit(Locale(code));
  }

  Future<void> select(String code) async {
    emit(Locale(code));
    await (await SharedPreferences.getInstance()).setString(_key, code);
  }
}
