import 'package:flutter_bloc/flutter_bloc.dart';

/// One load state for every screen. A null [data] with no error means loading.
class Load<T> {
  const Load({this.data, this.failed = false});
  final T? data;
  final bool failed;
}

class LoadCubit<T> extends Cubit<Load<T>> {
  LoadCubit(Future<T> Function() request) : super(Load<T>()) {
    load(request);
  }
  Future<T> Function()? _last;
  int _call = 0;

  Future<void> load([Future<T> Function()? request]) async {
    _last = request ?? _last;
    final call = ++_call;
    emit(Load<T>());
    try {
      final data = await _last!();
      if (!isClosed && call == _call) emit(Load<T>(data: data));
    } catch (_) {
      if (!isClosed && call == _call) emit(Load<T>(failed: true));
    }
  }
}
