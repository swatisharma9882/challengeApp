import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:sworn_app/data/datasources/shared_preferences.dart';
import 'package:sworn_app/generated/l10n.dart';
import 'package:sworn_app/presentation/widgets/common_loader.dart';
import 'package:sworn_app/presentation/widgets/gradient_button.dart';
import 'package:sworn_app/presentation/widgets/size_config.dart';
import 'package:sworn_app/app/modules/questions_screen/views/widget/question_widget.dart';

import '../controllers/questions_screen_controller.dart';

class QuestionsScreenView extends GetView<QuestionsScreenController> {
  const QuestionsScreenView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children:[
          Column(
          children: [
            SizedBox(height: SizeConfig.getHeight(79)),
            Obx(
              () => Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(controller.questions.length, (index) {
                  return Container(
                    margin: EdgeInsets.symmetric(horizontal: SizeConfig.getWidth(2)),
                    width: SizeConfig.getWidth(6),
                    height: SizeConfig.getHeight(6),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: index <= controller.currentQuestionIndex.value
                          ? Colors.white
                          : Colors.white.withValues(alpha: 0.3),
                    ),
                  );
                }),
              ),
            ),
            SizedBox(height: SizeConfig.getHeight(35)),
            QuestionWidget(),
            SizedBox(height: SizeConfig.getHeight(60)),
            GradientButton(
              onPressed: () {
                controller.nextQuestion();
              },
              text: S.of(context).next,
              height: SizeConfig.getHeight(50),
            ),
          ],
        ),
          Obx(
                () => controller.isLoading.value
                ? Container(
              color: Colors.black38,
              child: Center(child: CustomLoader()),
            )
                : SizedBox.shrink(),
          ),
        ]
      ),
    );
  }
}
