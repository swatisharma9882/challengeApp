import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:sworn_app/core/themes/images.dart';
import 'package:sworn_app/presentation/widgets/gradient_progress_indicator_widget.dart';
import 'package:sworn_app/presentation/widgets/size_config.dart';
import 'package:sworn_app/generated/l10n.dart';

class GoalCardWidget extends StatelessWidget {
  final String title;
  final String streak;
  final double progress;
  final String progressText;
  final String status;
  final int graceRemainingHours;

  const GoalCardWidget({
    super.key,
    required this.title,
    required this.streak,
    required this.progress,
    required this.progressText,
    required this.status,
    this.graceRemainingHours = 0,
  });

  @override
  Widget build(BuildContext context) {
    String iconPath;
    Color textColor;
    Color backgroundColor;

    switch (status) {
      case 'completed':
        iconPath = AppImages.completedIcon;
        textColor = Color(0xff00B834);
        backgroundColor = Color.fromRGBO(74, 240, 55, 0.25);
        break;
      case 'pending':
        iconPath = AppImages.pendingIcon;
        textColor = Color(0xffFFA500);
        backgroundColor = Color.fromRGBO(255, 165, 0, 0.25);
        break;
      case 'grace':
        iconPath = AppImages.warningIcon;
        textColor = Color(0xffFF3B30);
        backgroundColor = Color.fromRGBO(255, 59, 48, 0.25);
        break;
      default:
        iconPath = AppImages.completedIcon;
        textColor = Color(0xff00B834);
        backgroundColor = Color.fromRGBO(74, 240, 55, 0.25);
    }

    return Container(
      padding: EdgeInsets.symmetric(horizontal: SizeConfig.getWidth(20), vertical: SizeConfig.getHeight(10)),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title + Status
          Row(
            children: [
              Expanded(child: Text(title, style: Theme.of(context).textTheme.titleSmall)),
              Container(
                height: 22,
                padding: EdgeInsets.only(right: 8, left: 10),
                decoration: BoxDecoration(borderRadius: BorderRadius.circular(20), color: backgroundColor),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SvgPicture.asset(iconPath, height: 12, width: 12),
                    SizedBox(width: SizeConfig.getWidth(8)),
                    Text(status.capitalize!, style: Theme.of(context).textTheme.labelSmall?.copyWith(color: textColor)),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: SizeConfig.getHeight(5)),

          // Streak + Progress Text
          Row(
            children: [
              SvgPicture.asset(AppImages.streakIcon),
              SizedBox(width: SizeConfig.getWidth(3)),
              Text(streak, style: Theme.of(context).textTheme.labelSmall?.copyWith(color: Color(0xff858585))),
              SizedBox(width: SizeConfig.getWidth(100)),
              Text(progressText, style: Theme.of(context).textTheme.labelSmall?.copyWith(color: Color(0xff858585))),
            ],
          ),

          SizedBox(height: SizeConfig.getHeight(15)),

          GradientProgressIndicatorWidget(value: progress),

          if (status == 'grace') ...[
            SizedBox(height: SizeConfig.getHeight(8)),
            Text(
              S.of(context).gracePeriodRemaining(graceRemainingHours),
              style: Theme.of(
                context,
              ).textTheme.bodySmall?.copyWith(color: Color(0xffFF3B30), fontWeight: FontWeight.w500),
            ),
          ],
        ],
      ),
    );
  }
}
