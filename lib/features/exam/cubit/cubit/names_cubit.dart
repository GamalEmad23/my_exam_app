import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:meta/meta.dart';

part 'names_state.dart';

class NamesCubit extends Cubit<NamesState> {
  NamesCubit() : super(NamesInitial());

  Color initialColor = Colors.black;

  void changeColor(Color selectedColor) {
    initialColor = selectedColor;
    emit(NamesInitial());
  }
}
