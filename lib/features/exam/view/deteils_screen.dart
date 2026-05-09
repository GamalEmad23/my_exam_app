import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_exam_app/features/exam/cubit/cubit/names_cubit.dart';

class DetailsScreen extends StatelessWidget {
  const DetailsScreen({super.key, required this.name});

  final String name;
  @override
  Widget build(BuildContext context) {
    var cubit = context.read<NamesCubit>();
    return Scaffold(
      appBar: AppBar(title: Text("Details Scren")),

      body: Column(
        children: [
          Center(
            child: BlocBuilder<NamesCubit, NamesState>(
              builder: (context, state) {
                return Container(
                  height: 150,
                  width: 300,
                  decoration: BoxDecoration(
                    color: cubit.initialColor,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Center(
                    child: Text(
                      name,
                      style: TextStyle(color: Colors.white, fontSize: 25),
                    ),
                  ),
                );
              },
            ),
          ),
          SizedBox(height: 30),

          ///
          Row(
            mainAxisAlignment: .center,
            children: [
              GestureDetector(
                onTap: () {
                  cubit.changeColor(Colors.blue);
                },
                child: Container(
                  height: 50,
                  width: 120,
                  decoration: BoxDecoration(
                    color: Colors.blue,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Center(
                    child: Text(
                      "Blue",
                      style: TextStyle(color: Colors.white, fontSize: 20),
                    ),
                  ),
                ),
              ),

              SizedBox(width: 20),

              GestureDetector(
                onTap: () {
                  cubit.changeColor(Colors.red);
                },
                child: Container(
                  height: 50,
                  width: 120,
                  decoration: BoxDecoration(
                    color: Colors.red,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Center(
                    child: Text(
                      "Red",
                      style: TextStyle(color: Colors.white, fontSize: 20),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
