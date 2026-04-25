enum ButtonId { id1, id2, id3, id4 }

enum ButtonStatus { idle, loading, success, error }

abstract class ButtonEvent {
  const ButtonEvent();
}

class OnClicked extends ButtonEvent {
  final ButtonId id;

  const OnClicked({required this.id});
}
