import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:shimmer_animation/shimmer_animation.dart';
import 'package:sworn_app/app/modules/challenge_pot_screen/controllers/available_challenge_pot_controller.dart';
import 'package:sworn_app/app/modules/challenge_pot_screen/views/widgets/pot_detail_screen.dart';
import 'package:sworn_app/core/themes/colors.dart';
import 'package:sworn_app/core/themes/images.dart';
import 'package:sworn_app/core/utils/helpers.dart';
import 'package:sworn_app/presentation/widgets/common_snackbar.dart';
import 'package:sworn_app/presentation/widgets/gradient_progress_indicator_widget.dart';
import 'package:sworn_app/presentation/widgets/size_config.dart';

class AvailableChallengePotWidget extends GetView<AvailableChallengePotController> {
  const AvailableChallengePotWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return ListView.separated(
        physics: NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        itemCount: controller.availablePotItem.length,
        separatorBuilder: (_, __) => SizedBox(height: SizeConfig.getHeight(30)),
        itemBuilder: (context, index) {
          final availablePotItem = controller.availablePotItem[index];
          final List<Color> colors = availablePotItem.gradient ??  [Color(0xFFFFFFFF).withValues(alpha: 0.15), Color(0xFFBF00FF).withValues(alpha: 0.15)];
          final Color categoryBg = availablePotItem.categoryBg ?? Colors.black;
          final Color categoryText = availablePotItem.categoryText ?? Colors.white;
          final progressValue = (availablePotItem.totalParticipants / availablePotItem.maxParticipants)
              .clamp(0, 1)
              .toDouble();

          final String estPot = (availablePotItem.totalParticipants * (availablePotItem.amount ?? 0)).toString();

          return controller.availablePotItem.isEmpty?Center(child: Text('No data found', style: Theme.of(context).textTheme.labelLarge))
          :GestureDetector(
            onTap: () async {
              await controller.getPotDetail(availablePotItem.id);

              if (controller.potData.value != null) {
                Get.to(
                      () => PotDetailScreen(
                    potData: controller.potData.value!,
                    categoryText: categoryText,
                    categoryBg: categoryBg,
                        gradient:colors,

                      ),
                );
              } else {
                SnackBarUtil.showError("Unable to load pot details");
              }
            },
            child: Container(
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
                          imageUrl: availablePotItem.image,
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
                            availablePotItem.challengeCategory?.content??'',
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
                          availablePotItem.title,
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
                        ),
                        SvgPicture.asset(AppImages.shareIcon),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 5),
                    child: Text(
                      availablePotItem.description,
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
                                    text: '\$${availablePotItem.amount}\n',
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
                              colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
                            ),
                            SizedBox(width: 5),
                            RichText(
                              text: TextSpan(
                                children: [
                                  TextSpan(
                                    text: '\$$estPot\n',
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
                        Text(
                          '${availablePotItem.totalParticipants}/${availablePotItem.maxParticipants}',
                          style: Theme.of(context).textTheme.labelSmall,
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 5),
                    child: GradientProgressIndicatorWidget(
                      value: progressValue,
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
                            Text(Helpers().formatDate(availablePotItem.startDate), style: Theme.of(context).textTheme.bodySmall),
                            Text(
                              '${availablePotItem.payout}-based payout.',
                              style: Theme.of(context).textTheme.labelSmall?.copyWith(color: Color(0xffBEBEBE)),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                SizedBox(height: SizeConfig.getHeight(15)),
                ],
              ),
            ),
          );
        },
      );
    });
  }
}
