import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sawari/core/utils/log.dart';

class ActionState {
  const ActionState({this.busy = false, this.failed = false, this.result});
  final bool busy, failed;
  final Object? result;
}

/// For one-off writes such as booking and paying.
class ActionCubit extends Cubit<ActionState> {
  ActionCubit() : super(const ActionState());

  Future<void> run(Future<Object> Function() action) async {
    if (state.busy) return;
    emit(const ActionState(busy: true));
    try {
      final result = await action();
      if (!isClosed) emit(ActionState(result: result));
    } catch (e, s) {
      Log.e(e, s);
      if (!isClosed) emit(const ActionState(failed: true));
    }
  }
}
