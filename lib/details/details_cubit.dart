import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_list_06flu/details/detail_state.dart';

class DetailsCubit extends Cubit<DetailState> {
  DetailsCubit() : super(DetailState());

  void changeIsEdited(bool value) {
    emit(state.copyWith(isEdited: value));
  }
}
