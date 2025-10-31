import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:get/get.dart';
import 'package:shimmer_animation/shimmer_animation.dart';
import 'package:sworn_app/app/modules/create_pod_screen/views/widgets/payout_structure_widget.dart';
import 'package:sworn_app/core/themes/colors.dart';
import 'package:sworn_app/core/themes/images.dart';
import 'package:sworn_app/data/model/response_model/pod_detail_response.dart';
import 'package:sworn_app/presentation/widgets/common_layout.dart';
import 'package:sworn_app/presentation/widgets/gradient_button.dart';
import 'package:sworn_app/presentation/widgets/size_config.dart';

import '../controllers/pot_payment_screen_controller.dart';

class PotPaymentScreenView extends GetView<PotPaymentScreenController> {
  const PotPaymentScreenView({super.key});
  @override
  Widget build(BuildContext context) {
    final args = Get.arguments;

    final PotData podData = args['potData'];
    final Color categoryBg = args['categoryBg'];
    final Color categoryText = args['categoryText'];
    final List<Color> gradient = args['gradient'];

    final num amount = podData.amount ?? 0.0;
    final double processingFeePercent = 2.95;
    final double processingFee = (amount * processingFeePercent) / 100;
    final double total = amount + processingFee;

    final String estPot = (podData.totalParticipants??0 * amount).toString();


    return CommonLayout(
      headerTitle: 'Join Challenge Pot',
      boldWords: ['Pot'],
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Column(
          children: [
            Text(
              'Put your money where your goals are',
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: AppColors.white, fontWeight: FontWeight.w300),
            ),
            SizedBox(height: SizeConfig.getHeight(30)),

            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: gradient,
                  stops: const [0.4, 0.8],
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Stack(
                    children: [
                      ClipRRect(
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(12),
                          topRight: Radius.circular(16),
                        ),
                        child: CachedNetworkImage(
                          imageUrl: podData.image??'',
                          height: SizeConfig.getHeight(230),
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
                            podData.challengeCategory?.content ?? 'N/A',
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
                          podData.title??'N/A',
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
                        ),
                        SvgPicture.asset(AppImages.shareIcon),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 5),
                    child: Text(
                      podData.description??'N/A',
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
                                    text: '\$$amount\n',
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
                            SvgPicture.asset(AppImages.communityIcon),
                            SizedBox(width: 5),
                            RichText(
                              text: TextSpan(
                                children: [
                                  TextSpan(
                                    text: '${podData.totalParticipants??'N/A'}\n',
                                    style: Theme.of(context).textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w700),
                                  ),
                                  TextSpan(text: 'Participants', style: Theme.of(context).textTheme.bodySmall),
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
                    padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16),
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        border: Border.all(color: Color(0xff707070)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              SvgPicture.asset(AppImages.trophyOutlineIcon),
                              SizedBox(width: SizeConfig.getWidth(8)),
                              Text(
                                'Payout Structure',
                                style: Theme.of(
                                  context,
                                ).textTheme.labelMedium?.copyWith(fontWeight: FontWeight.w700, color: AppColors.white),
                              ),
                            ],
                          ),
                          SizedBox(height: SizeConfig.getHeight(10)),
                          Text(
                            podData.payout?.toUpperCase()??'N/A',
                            style: Theme.of(
                              context,
                            ).textTheme.labelMedium?.copyWith(fontWeight: FontWeight.w700, color: AppColors.white),
                          ),
                          SizedBox(height: SizeConfig.getHeight(3)),
                          Text(
                            'Payouts weighted by streak strength and completion quality',
                            style: Theme.of(
                              context,
                            ).textTheme.labelMedium?.copyWith(fontWeight: FontWeight.w300, color: AppColors.white),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: SizeConfig.getHeight(20)),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              decoration: BoxDecoration(borderRadius: BorderRadius.circular(20), color: AppColors.yellowLight),

              child: Column(
                children: [
                  Row(
                    children: [
                      SvgPicture.asset(AppImages.cardOutlineIcon),
                      Text(
                        'Payment Method',
                        style: Theme.of(
                          context,
                        ).textTheme.labelMedium?.copyWith(fontWeight: FontWeight.w700, color: AppColors.blackLight),
                      ),
                    ],
                  ),
                  SizedBox(height: SizeConfig.getHeight(18)),
                  Obx(
                    () => Column(
                      children: [
                        PayoutStructureWidget(
                          value: 'card',
                          groupValue: controller.selectedPayoutMethod.value,
                          headingText: "Credit/Debit Card",
                          text: '**** **** **** 4638',
                          icon: AppImages.cardOutlineIcon,
                          onChanged: (val) => controller.changeValue(val),
                          textColor: AppColors.black,
                          unselectedRadioColor: AppColors.black,
                        ),
                        SizedBox(height: SizeConfig.getHeight(12)),
                        PayoutStructureWidget(
                          value: 'wallet',
                          groupValue: controller.selectedPayoutMethod.value,
                          headingText: 'SWORN Wallet',
                          text: ' Balance: \$127.50',
                          icon: AppImages.walletIcon,
                          onChanged: (val) => controller.changeValue(val),
                          textColor: AppColors.black,
                          unselectedRadioColor: AppColors.black,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: SizeConfig.getHeight(20)),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Row(
                children: [
                  SvgPicture.asset(AppImages.dollarIcon),
                  Text(
                    'Cost Breakdown',
                    style: Theme.of(
                      context,
                    ).textTheme.labelMedium?.copyWith(color: AppColors.white, fontWeight: FontWeight.w700),
                  ),
                ],
              ),
            ),
            SizedBox(height: SizeConfig.getHeight(10)),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Buy-in Amount', style: Theme.of(context).textTheme.bodySmall),
                  Text('\$$amount', style: Theme.of(context).textTheme.bodySmall),
                ],
              ),
            ),
            SizedBox(height: SizeConfig.getHeight(10)),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Processing Fee (2.9%)', style: Theme.of(context).textTheme.bodySmall),
                  Text('\$${processingFee.toStringAsFixed(2)}', style: Theme.of(context).textTheme.bodySmall),
                ],
              ),
            ),
            Divider(color: AppColors.primaryMid),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Total', style: Theme.of(context).textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w600)),
                  Text(total.toStringAsFixed(2),
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: SizeConfig.getHeight(20)),
            Obx(() {
              return Container(
                padding: EdgeInsets.only(left: 20, top: 10, right: 10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: AppColors.greyBoarder),
                ),

                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Checkbox(
                      value: controller.isCheckedTerms.value,
                      onChanged: (bool? value) {
                        controller.isCheckedTerms.value = value ?? false;
                      },
                      activeColor: AppColors.white,
                      checkColor: AppColors.black,
                      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      visualDensity: VisualDensity.compact,
                    ),

                    SizedBox(width: SizeConfig.getWidth(10)),
                    Expanded(
                      child: RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: 'I understand and agree to the challenge pot terms\n',
                              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                fontSize: SizeConfig.getTextSize(10),
                                fontWeight: FontWeight.w600,
                                color: AppColors.termsColor,
                              ),
                            ),
                            TextSpan(
                              text:
                                  "• Buy-ins are non-refundable once the challenge starts \n• Only verified completers are eligible for payouts \n• Payouts are processed within 3-5 business days after challenge ends \n• Platform fee (5%) applies to all winnings\n",
                              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                fontSize: SizeConfig.getTextSize(10),
                                fontWeight: FontWeight.w300,
                                color: AppColors.termsColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }),
            SizedBox(height: SizeConfig.getHeight(20)),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: GradientButton(
                height: SizeConfig.getHeight(50),
                onPressed: () {},
                text: 'Pay ${total.toStringAsFixed(2)} & Join Challenge',
              ),
            ),
            SizedBox(height: SizeConfig.getHeight(20)),
          ],
        ),
      ),
    );
  }
}
