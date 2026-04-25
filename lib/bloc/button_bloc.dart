import 'package:flutter_bloc/flutter_bloc.dart';
import 'button_event.dart';
import 'button_state.dart';

class ButtonBloc extends Bloc<ButtonEvent, ButtonState> {
  ButtonBloc() : super(const ButtonState()) {
    on<OnClicked>(_onClicked);
  }

  Future<void> _onClicked(OnClicked event, Emitter<ButtonState> emit) async {
    // 🔵 loading
    final loadingMap = Map<ButtonId, ButtonStatus>.from(state.status);
    loadingMap[event.id] = ButtonStatus.loading;

    emit(state.copyWith(status: loadingMap));

    try {
      await Future.delayed(const Duration(seconds: 3));
      if (event.id == ButtonId.id2) {
        throw Exception("Forced error for testing");
      }

      // 🟢 success
      final successMap = Map<ButtonId, ButtonStatus>.from(state.status);
      successMap[event.id] = ButtonStatus.success;

      emit(state.copyWith(status: successMap));
    } catch (e) {
      // 🔴 error
      final errorMap = Map<ButtonId, ButtonStatus>.from(state.status);
      errorMap[event.id] = ButtonStatus.error;

      emit(state.copyWith(status: errorMap));
    }
  }
}
