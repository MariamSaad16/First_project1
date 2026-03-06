import 'package:flutter/material.dart';
import 'package:flutter_application_1/constants/colors.dart';

class Task {
  IconData? icondata;
  String? title;
  Color? bgcolor;
  Color? iconColor;
  Color? btncolor;
  num? left;
  num? done;
  bool islast;
  Task({
    this.bgcolor,
    this.btncolor,
    this.done,
    this.iconColor,
    this.icondata,
    this.islast =false,
    this.left,
    this.title,
  });
  static List<Task> generateTasks() {
    return [
      Task(
        icondata: Icons.person_rounded,
        title: 'Person',
        bgcolor: kYellowLight,
        iconColor: kYellowDark,
        btncolor: kYellow,
        left: 3,
        done: 1,
      ),
      Task(
        icondata: Icons.cases_rounded,
        title: 'Work',
        bgcolor: kRedLight,
        iconColor: kRedDark,
        btncolor: kRed,
        left: 0,
        done: 0,
      ),

      Task(
        icondata: Icons.favorite_rounded,
        title: 'Health',
        bgcolor: kBlueLight,
        iconColor: kBlueDark,
        btncolor: kBlue,
        left: 0,
        done: 0,
      ),
      Task(islast: true)

    ];
  }
}
