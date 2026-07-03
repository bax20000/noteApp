class DetailState {
  final bool isEdited;

  DetailState({this.isEdited = false});

  DetailState copyWith({bool? isEdited}) {
    return DetailState(isEdited: isEdited ?? this.isEdited);
  }
}
