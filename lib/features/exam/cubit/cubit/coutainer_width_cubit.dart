import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'coutainer_width_state.dart';

class CoutainerWidthCubit extends Cubit<CoutainerWidthState> {
  CoutainerWidthCubit() : super(CoutainerWidthInitial());

  double h = 20;

  void incrementHight() {
    h += 10;
    emit(CoutainerWidthInitial());
  }

  void decrementHight() {
    h -= 10;
    emit(CoutainerWidthInitial());
  }
}
