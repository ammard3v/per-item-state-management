import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loading/bloc/button_bloc.dart';
import 'package:loading/chip_screen.dart';
import 'package:loading/test.dart';
// import 'package:loading/chip_screen.dart';
// import 'package:loading/test.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MultiBlocProvider(
        providers: [
          BlocProvider<ButtonBloc>(
            create: (BuildContext context) => ButtonBloc(),
          ),
        ],
        child: const Scaffold(
          // backgroundColor: Colors.black,
          body: Padding(padding: EdgeInsets.all(40.0), child: TestPage()),
        ),
      ),
    );
  }
}
