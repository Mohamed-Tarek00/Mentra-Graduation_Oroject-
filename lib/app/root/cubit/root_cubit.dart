import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'root_state.dart';

class RootCubit extends Cubit<int> {
  RootCubit() : super(0);

  void changeTab(int index) {
    if (state == index) return;
    emit(index);
  }
}
