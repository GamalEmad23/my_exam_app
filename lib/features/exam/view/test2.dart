import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_exam_app/features/exam/cubit/cubit/container_color_change_cubit.dart';

class Test2 extends StatelessWidget {
  const Test2({super.key});

  @override
  Widget build(BuildContext context) {
    var cubit = context.read<ContainerColorChangeCubit>();
    return Scaffold(
      appBar: AppBar(),

      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Column(
          children: [
            Center(
              child:
                  BlocBuilder<
                    ContainerColorChangeCubit,
                    ContainerColorChangeState
                  >(
                    builder: (context, state) {
                      return Container(
                        decoration: BoxDecoration(color: cubit.color),
                        width: 250,
                        height: 300,
                      );
                    },
                  ),
            ),

            ElevatedButton(
              onPressed: () {
                cubit.changeColor(Colors.green);
              },
              child: Text("Green"),
            ),
            ElevatedButton(
              onPressed: () {
                cubit.changeColor(Colors.red);
              },
              child: Text("Red"),
            ),
            ElevatedButton(
              onPressed: () {
                cubit.changeColor(Colors.blue);
              },
              child: Text("Blue"),
            ),
          ],
        ),
      ),
    );
  }
}
