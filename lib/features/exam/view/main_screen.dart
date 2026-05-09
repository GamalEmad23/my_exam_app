// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_exam_app/features/exam/cubit/cubit/names_cubit.dart';
import 'package:my_exam_app/features/exam/model/Names_list.dart';
import 'package:my_exam_app/features/exam/view/deteils_screen.dart';

class MainScreen extends StatelessWidget {
  MainScreen({super.key});

  MyNames myNames = MyNames();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Names Screen')),
      body: Center(
        child: ListView.separated(
          separatorBuilder: (context, index) => Divider(),
          itemCount: myNames.names.length,
          itemBuilder: (context, index) => Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => BlocProvider(
                      create: (context) => NamesCubit(),
                      child: DetailsScreen(name: myNames.names[index]),
                    ),
                  ),
                );
              },
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(20),
                ),
                height: 70,
                child: Center(
                  child: Text(
                    myNames.names[index],
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
