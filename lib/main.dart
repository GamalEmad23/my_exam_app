import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_exam_app/features/exam/cubit/cubit/container_color_change_cubit.dart';
import 'package:my_exam_app/features/exam/cubit/cubit/coutainer_width_cubit.dart';
import 'package:my_exam_app/features/exam/view/test_screen.dart';

void main() {
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => CoutainerWidthCubit()),
        BlocProvider(create: (context) => ContainerColorChangeCubit()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: TestScreen());
  }
}
