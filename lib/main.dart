import 'package:flutter/material.dart';
import 'package:hvef_app/features/profiles/presentation/profile_selection_screen.dart';

void main() {
  runApp(const HvefApp());
}

class HvefApp extends StatelessWidget {
  const HvefApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'HVEF Therapy App',
      debugShowCheckedModeBanner: false, //tắt nhãn debug
      theme: ThemeData(
        brightness: Brightness.light, //chế độ tối
        primarySwatch: Colors.blue,
      ),
      //demo container
      home: const ProfileSelectionScreen(),
    );
  }
}
