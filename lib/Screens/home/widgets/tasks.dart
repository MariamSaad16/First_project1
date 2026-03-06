import 'package:flutter/material.dart';
import 'package:flutter_application_1/models/Task.dart';
import 'package:dotted_border/dotted_border.dart';

class tasks extends StatelessWidget {
  final List<Task> taskslist = Task.generateTasks();

  @override
  Widget build(BuildContext context) {
    return Container(
     
      margin: EdgeInsets.only(left: 20),
      padding: EdgeInsets.symmetric(horizontal: 10),
      child: GridView.builder(
        itemCount: taskslist.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
        ),
        itemBuilder: (context, index) => taskslist[index].islast
            ? _buildAddTask()
            : _buildTask(context, taskslist[index]),
      ),
    );
  }

  Widget _buildAddTask() {
    return DottedBorder(
      borderType:BorderType.Rect,
      radius: Radius.circular(30),
      dashPattern: [10,10],
      color: Colors.grey,
      strokeWidth: 2,
      child: Center(
        child: Text("+ Add",
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),),
      )

    );
  }

  Widget _buildTask(BuildContext context, Task task) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: task.bgcolor,
        borderRadius: BorderRadius.circular(20),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          SizedBox(height: 8),
          Icon(task.icondata, color: task.iconColor, size: 30),
          SizedBox(height: 25),
          Text(
            "${task.title}",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
          ),

          SizedBox(height: 15),
          Row(
            
            children: [
            
            _buildtext(task.btncolor!,task.iconColor!,'${task.left} left'),

            SizedBox(width: 12,),
            _buildtext(Colors.white,task.iconColor!,'${task.done} done')]),
        ],
      ),
    );
  }

  Widget _buildtext(Color bgcolor,Color txcolor,String txt) {
    return Container(
      //padding: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
      decoration: BoxDecoration(
        color: bgcolor,
        borderRadius: BorderRadius.circular(15)
      ),
      child: Text(txt,style: TextStyle(
        color: txcolor,
      ),),
    );
  }
}
