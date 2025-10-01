import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/explore_screen_controller.dart';

class ExploreScreenView extends GetView<ExploreScreenController> {
  const ExploreScreenView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: Center(
        child: Text('explore',style: TextStyle(color: Colors.white),),
      ),

    );
  }
}
