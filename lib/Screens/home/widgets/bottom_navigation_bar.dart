import 'package:flutter/material.dart';

class bottomNavigationBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      
      items:[BottomNavigationBarItem(
        
        label: "Home",
        icon:Icon(Icons.home_rounded) ),
        

        BottomNavigationBarItem(
        
        label: "Person",
        icon:Icon(Icons.person_rounded) )
        
        
        
        ] 
        
        
        
        
         );
  }
}
