import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:shimmer_animation/shimmer_animation.dart';
import 'package:sworn_app/app/modules/challenge_pot_screen/controllers/completed_challenge_pot_controller.dart';
import 'package:sworn_app/core/themes/colors.dart';
import 'package:sworn_app/core/themes/images.dart';
import 'package:sworn_app/core/utils/app_logger.dart';
import 'package:sworn_app/presentation/widgets/size_config.dart';

class CompletedChallengePotWidget extends GetView<CompletedChallengePotController> {
  const CompletedChallengePotWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
        ()=> ListView.separated(
        physics: NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        itemCount: controller.completedPotItem.length,
        separatorBuilder: (_, __) => SizedBox(height: SizeConfig.getHeight(30)),
        itemBuilder: (context, index) {
          final challenge = controller.completedPotItem[index];
          AppLogger.instance.e(challenge);
          final List<Color> colors = challenge.gradient ?? [Colors.grey, Colors.grey];
          final Color categoryBg = challenge.categoryBg ?? Colors.black;
          final Color categoryText = challenge.categoryText ?? Colors.white;
          return controller.completedPotItem.isEmpty?Center(child: Text('No data found', style: Theme.of(context).textTheme.labelLarge))
              :Container(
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
                    ClipRRect(
                      borderRadius: const BorderRadius.only(topLeft: Radius.circular(12), topRight: Radius.circular(16)),
                      child: CachedNetworkImage(
                        imageUrl:challenge.potId?.image??"",
                        height: SizeConfig.getHeight(210),
                        width: double.infinity,
                        fit: BoxFit.cover,

                        placeholder: (context, url) => Shimmer(
                          duration: const Duration(seconds: 3),
                          interval: const Duration(seconds: 5),
                          color: AppColors.white,
                          colorOpacity: 0.2,
                          enabled: true,
                          direction: const ShimmerDirection.fromLTRB(),
                          child: Container(
                            height: SizeConfig.getHeight(210),
                            width: double.infinity,
                            color: AppColors.grey,
                          ),
                        ),

                        errorWidget: (context, url, error) => Container(
                          height: SizeConfig.getHeight(210),
                          width: double.infinity,
                          color: AppColors.grey,
                          alignment: Alignment.center,
                          child: const Icon(Icons.error, color: Colors.white, size: 40),
                        ),

                        imageBuilder: (context, imageProvider) => Container(
                          height: SizeConfig.getHeight(210),
                          width: double.infinity,
                          decoration: BoxDecoration(
                            image: DecorationImage(image: imageProvider, fit: BoxFit.cover),
                          ),
                        ),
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
                          "challengeCategory",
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
                        challenge.potId?.title??"",
                        style: Theme.of(
                          context,
                        ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
                      ),
                      SvgPicture.asset(AppImages.shareIcon),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 5),
                  child: Text(
                    challenge.potId?.title ??
                        'Complete 75 days of discipline with daily workouts, diet, reading, and cold showers',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(color: const Color(0xffBEBEBE)),
                  textAlign: TextAlign.left,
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
                                  text: '\$${challenge.amount}\n',
                                  style: Theme.of(
                                    context,
                                  ).textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w700),
                                ),
                                TextSpan(text: 'Total Pot', style: Theme.of(context).textTheme.bodySmall),
                              ],
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          SvgPicture.asset(
                            AppImages.communityIcon,
                            height: SizeConfig.getHeight(18),
                            width: SizeConfig.getWidth(18),
                          ),
                          SizedBox(width: 5),
                          RichText(
                            text: TextSpan(
                              children: [
                                TextSpan(
                                  text: '8/20\n',
                                  style: Theme.of(
                                    context,
                                  ).textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w700),
                                ),
                                TextSpan(text: 'Winners', style: Theme.of(context).textTheme.bodySmall),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                Container(
                  margin: EdgeInsets.symmetric(
                    horizontal: SizeConfig.getWidth(16),
                    vertical: SizeConfig.getHeight(5),
                  ),
                  padding: EdgeInsets.symmetric(horizontal: SizeConfig.getWidth(16)),

                  height: SizeConfig.getHeight(80),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          SvgPicture.asset(AppImages.calenderIcon),
                          SizedBox(width: SizeConfig.getWidth(8)),
                          Text('You Won!', style: Theme.of(context).textTheme.bodySmall),
                        ],
                      ),

                      Text('+\$50', style: Theme.of(context).textTheme.bodySmall),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
