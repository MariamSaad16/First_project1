import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_application_1/Screens/home/widgets/bottom_navigation_bar.dart';
import 'package:flutter_application_1/Screens/home/widgets/floatingAction.dart';
import 'package:flutter_application_1/Screens/home/widgets/go_premium.dart';
import 'package:flutter_application_1/Screens/home/widgets/tasks.dart';

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(statusBarColor: Colors.transparent),

    );

    return Scaffold(
      appBar: _buildAppBar(),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GoPremium(),
            Container(
              padding: EdgeInsets.all(10),
              child: Text("Tasks" ,style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),),
            ),
            Expanded(child: tasks()),
            
          ],
        ),

         bottomNavigationBar: bottomNavigationBar(),

            floatingActionButton: Floatingaction(),
    );
  }

  AppBar _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      title: 
         Row(children:
         [ Container(
          
          height: 70,
          width: 70,
          padding: EdgeInsets.only(left:10 ),
          
          child: ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.asset("images/2.jpg")
         
         
         )
         
         
         ),

         SizedBox(width: 20),

         Text("Hi,Iam mariam "
         ,style: TextStyle(fontSize: 25,
         fontWeight: FontWeight.bold,
         color: Colors.black),)
         
         ]
         
         
         
         ),

         actions: [
          Icon(Icons.more_vert,color: Colors.black, size: 40,)
         ],
      
    );
  }
}
