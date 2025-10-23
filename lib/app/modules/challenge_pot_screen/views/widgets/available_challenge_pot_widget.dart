import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:sworn_app/app/modules/challenge_pot_screen/controllers/available_challenge_pot_controller.dart';
import 'package:sworn_app/core/themes/colors.dart';
import 'package:sworn_app/core/themes/images.dart';
import 'package:sworn_app/presentation/widgets/gradient_button.dart';
import 'package:sworn_app/presentation/widgets/gradient_progress_indicator_widget.dart';
import 'package:sworn_app/presentation/widgets/size_config.dart';

class AvailableChallengePotWidget extends GetView<AvailableChallengePotController> {
  const AvailableChallengePotWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      physics: NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: controller.availableChallenges.length,
      separatorBuilder: (_, __) => SizedBox(height: SizeConfig.getHeight(30)),
      itemBuilder: (context, index) {
        final challenge = controller.availableChallenges[index];
        final List<Color> colors = List<Color>.from(challenge['gradient']);
        final Color categoryBg = challenge['categoryBg'];
        final Color categoryText = challenge['categoryText'];
        return Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: colors,
              stops: const [0.4, 0.8],
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.only(topLeft: Radius.circular(12), topRight: Radius.circular(16)),

                    ),
                    child: Image.asset(
                      challenge['image'],
                      height: SizeConfig.getHeight(210),
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Positioned(
                    top: SizeConfig.getHeight(12),
                    left: SizeConfig.getWidth(15),
                    child: Container(
                      alignment: Alignment.center,
                      height: SizeConfig.getHeight(30),
                      padding: EdgeInsets.symmetric(horizontal: SizeConfig.getWidth(15)),
                      decoration: BoxDecoration(color: AppColors.black, borderRadius: BorderRadius.circular(20)),
                      child: Text(
                        'Starting Soon',
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(color: AppColors.white),
                      ),
                    ),
                  ),
                  Positioned(
                    top: SizeConfig.getHeight(12),

                    right: SizeConfig.getWidth(15),
                    child: Container(
                      alignment: Alignment.center,
                      height: SizeConfig.getHeight(30),
                      padding: EdgeInsets.symmetric(horizontal: SizeConfig.getWidth(15)),
                      decoration: BoxDecoration(color: categoryBg, borderRadius: BorderRadius.circular(20)),
                      child: Text(
                        challenge['category'],
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(color: categoryText),
                      ),
                    ),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.only(left: 16.0, right: 16.0, top: 12.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      challenge['title'],
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
                    ),
                    SvgPicture.asset(AppImages.shareIcon),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 5),
                child: Text(
                  challenge['description'] ??
                      'Complete 75 days of discipline with daily workouts, diet, reading, and cold showers',
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(color: const Color(0xffBEBEBE)),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 5),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        SvgPicture.asset(
                          AppImages.potIcon,
                          height: SizeConfig.getHeight(22),
                          width: SizeConfig.getWidth(22),
                        ),
                        SizedBox(width: 5),
                        RichText(
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text: '\$35\n',
                                style: Theme.of(context).textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w700),
                              ),
                              TextSpan(text: 'Buy in', style: Theme.of(context).textTheme.bodySmall),
                            ],
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        SvgPicture.asset(
                          AppImages.moneyIcon,
                          colorFilter: const ColorFilter.mode(
                              Colors.white, BlendMode.srcIn),
                        ),
                        SizedBox(width: 5),
                        RichText(
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text: '\$3555\n',
                                style: Theme.of(context).textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w700),
                              ),
                              TextSpan(text: 'Est. Pot', style: Theme.of(context).textTheme.bodySmall),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Participants', style: Theme.of(context).textTheme.labelSmall),
                    Text('15/50', style: Theme.of(context).textTheme.labelSmall),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 5),
                child: GradientProgressIndicatorWidget(
                  value: 0.8,
                  minHeight: 5,
                  backgroundColor: Color(0xff545454),
                  borderRadius: BorderRadius.all(Radius.circular(3)),
                ),
              ),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Text(
                  'Minimum needed to start',
                  style: Theme.of(
                    context,
                  ).textTheme.labelSmall?.copyWith(fontSize: 8, fontWeight: FontWeight.w600, color: AppColors.white),
                ),
              ),
              SizedBox(height: SizeConfig.getHeight(10)),
              Container(
                margin: EdgeInsets.symmetric(horizontal: SizeConfig.getWidth(16), vertical: SizeConfig.getHeight(5)),
                padding: EdgeInsets.symmetric(horizontal: SizeConfig.getWidth(16)),

                height: SizeConfig.getHeight(80),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Row(
                  children: [
                    SvgPicture.asset(AppImages.calenderIcon),
                    SizedBox(width: SizeConfig.getWidth(8)),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('Starts: 01-09-2025', style: Theme.of(context).textTheme.bodySmall),
                        Text(
                          'Performance-based payout.',
                          style: Theme.of(context).textTheme.labelSmall?.copyWith(color: Color(0xffBEBEBE)),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: SizeConfig.getHeight(15)),
              GradientButton(onPressed: () {}, text: 'Join for \$30'),
              SizedBox(height: SizeConfig.getHeight(25)),
            ],
          ),
        );
      },
    );
  }
}
