import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_exam_app/features/exam/cubit/cubit/coutainer_width_cubit.dart';
import 'package:my_exam_app/features/exam/view/test2.dart';

class TestScreen extends StatefulWidget {
  const TestScreen({super.key});

  @override
  State<TestScreen> createState() => _TestScreenState();
}

class _TestScreenState extends State<TestScreen> {
  @override
  Widget build(BuildContext context) {
    var cubit = context.read<CoutainerWidthCubit>();

    return Scaffold(
      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Column(
          children: [
            BlocBuilder<CoutainerWidthCubit, CoutainerWidthState>(
              builder: (context, state) {
                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => Test2()),
                    );
                  },
                  child: Container(
                    decoration: BoxDecoration(color: Colors.amber),
                    height: cubit.h,
                    width: 400,
                  ),
                );
              },
            ),
            SizedBox(height: 100),

            ElevatedButton(
              onPressed: () {
                cubit.incrementHight();
              },
              child: Text("Increment"),
            ),
            ElevatedButton(
              onPressed: () {
                cubit.decrementHight();
              },
              child: Text("decrement"),
            ),
          ],
        ),
      ),
    );
  }
}
