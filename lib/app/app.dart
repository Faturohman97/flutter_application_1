import 'package:flutter/material.dart';

import '../ui/main_screen.dart';

class Apps extends StatelessWidget{
  const Apps({super.key});

  @override
  Widget build(BuildContext context){
    return MaterialApp(
      home: MainScreen(),
    );
  }
}