import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:sworn_app/app/modules/create_pod_screen/controllers/create_pod_screen_controller.dart';
import 'package:sworn_app/core/themes/colors.dart';
import 'package:sworn_app/core/themes/images.dart';
import 'package:sworn_app/generated/l10n.dart';
import 'package:sworn_app/presentation/widgets/size_config.dart';

class PodAmountContainerWidget extends StatelessWidget {
  final String buyAmount;
  final String splitValue;
  const PodAmountContainerWidget({super.key,required this.buyAmount,required this.splitValue});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: SizeConfig.getHeight(25)),
        Container(
          padding: EdgeInsets.symmetric(vertical: SizeConfig.getHeight(20), horizontal: SizeConfig.getWidth(20)),
          decoration: BoxDecoration(color: AppColors.yellowLight, borderRadius: BorderRadius.circular(15)),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  SvgPicture.asset(
                    AppImages.potIcon,
                    height: SizeConfig.getHeight(22),
                    width: SizeConfig.getWidth(22),
                    colorFilter: const ColorFilter.mode(AppColors.blackLight, BlendMode.srcIn),
                  ),
                  SizedBox(width: 5),
                  RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: buyAmount,
                          style: Theme.of(
                            context,
                          ).textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w700, color: AppColors.blackLight),
                        ),
                        TextSpan(
                          text: S.of(context).totalPot,
                          style: Theme.of(
                            context,
                          ).textTheme.bodySmall?.copyWith(color: AppColors.blackLight, fontWeight: FontWeight.w300),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  SvgPicture.asset(
                    AppImages.moneyIcon,
                    height: SizeConfig.getHeight(18),
                    width: SizeConfig.getWidth(18),
                  ),
                  SizedBox(width: 5),
                  RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: splitValue,
                          style: Theme.of(
                            context,
                          ).textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w700, color: AppColors.blackLight),
                        ),
                        TextSpan(
                          text: S.of(context).potentialWinnerPayout,
                          style: Theme.of(
                            context,
                          ).textTheme.bodySmall?.copyWith(color: AppColors.blackLight, fontWeight: FontWeight.w300),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
