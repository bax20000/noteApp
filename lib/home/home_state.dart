enum HomeStatus { success, empty, error }

class HomeState {
  final HomeStatus status;

  HomeState({this.status = HomeStatus.empty});
  HomeState copyWith({HomeStatus? status}) {
    return HomeState(status: status ?? this.status);
  }
}

// class HomeCubit extends Cubit<HomeState> {
//   HomeCubit() : super(HomeState());

//   void increment() {
//     emit(HomeState(number: state.number + 1));
//   }

//   void decrement() {
//     emit(HomeState(number: state.number - 1));

//   }
// }
