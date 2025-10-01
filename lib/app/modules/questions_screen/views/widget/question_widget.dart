import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sworn_app/app/modules/questions_screen/controllers/questions_screen_controller.dart';
import 'package:sworn_app/core/themes/colors.dart';
import 'package:sworn_app/presentation/widgets/custom_dropdown.dart';
import 'package:sworn_app/presentation/widgets/size_config.dart';

class QuestionWidget extends GetView<QuestionsScreenController> {
  const QuestionWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Padding(
        padding: EdgeInsets.symmetric(horizontal: SizeConfig.getWidth(20)),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            RichText(
              textAlign: TextAlign.left,
              text: TextSpan(
                style: Theme.of(context).textTheme.headlineLarge?.copyWith(fontWeight: FontWeight.w300),
                children: [
                  TextSpan(text: controller.currentQuestion['title'] + " "),
                  TextSpan(
                    text: controller.currentQuestion['highlight'],
                    style: Theme.of(context).textTheme.headlineLarge?.copyWith(fontWeight: FontWeight.w600),
                  ),
                  TextSpan(text: "?"),
                ],
              ),
            ),

            SizedBox(height: SizeConfig.getHeight(40)),

            CustomDropdown(
              hint: controller.currentQuestion['category'],
              value: controller.currentSelectedAnswer,
              items: List<String>.from(controller.currentQuestion['options']),
              onChanged: (value) {
                if (value != null) {
                  controller.selectAnswer(value);
                }
              },
              backgroundColor: AppColors.black,
              borderColor: Color(0xffB7B7B7),
              textColor: AppColors.white,
              borderRadius: 8,
            ),
          ],
        ),
      );
    });
  }
}
