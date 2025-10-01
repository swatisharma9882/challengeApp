import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/clock_in_screen_controller.dart';

class ClockInScreenView extends GetView<ClockInScreenController> {
  const ClockInScreenView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: Center(
        child: Text('clockin',style: TextStyle(color: Colors.white),),
      ),

    );
  }
}
