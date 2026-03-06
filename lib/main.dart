import 'package:flutter/material.dart';
import 'package:flutter_application_1/Screens/home/home.dart';
import 'package:flutter/rendering.dart';
void main() {
  debugPaintSizeEnabled = false;
  runApp(Home());

}


class Home extends StatelessWidget{
  @override
  Widget build(BuildContext context){
    return MaterialApp(

      
      debugShowCheckedModeBanner: false,
      title: " Test App",
      home: HomePage(),



    );
  }
}