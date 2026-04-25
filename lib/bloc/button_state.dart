// class ButtonState {
//   final Set<ButtonId> loadingIds;

//   const ButtonState({this.loadingIds = const {}});

//   ButtonState copyWith({Set<ButtonId>? loadingIds}) {
//     return ButtonState(loadingIds: loadingIds ?? this.loadingIds);
//   }
// }

import 'button_event.dart';

class ButtonState {
  final Map<ButtonId, ButtonStatus> status;

  const ButtonState({this.status = const {}});

  ButtonState copyWith({Map<ButtonId, ButtonStatus>? status}) {
    return ButtonState(status: status ?? this.status);
  }
}
