import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:meta/meta.dart';

part 'container_color_change_state.dart';

class ContainerColorChangeCubit extends Cubit<ContainerColorChangeState> {
  ContainerColorChangeCubit() : super(ContainerColorChangeInitial());

  Color color = Colors.black;

  void changeColor(Color colorSelect){
      color=colorSelect;
      emit(ContainerColorChangeInitial());
  } 
}
