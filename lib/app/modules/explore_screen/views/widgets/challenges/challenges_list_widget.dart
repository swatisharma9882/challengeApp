import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sworn_app/core/themes/colors.dart';
import 'package:sworn_app/core/themes/images.dart';
import 'package:sworn_app/presentation/widgets/size_config.dart';
import 'package:sworn_app/presentation/widgets/gradient_button.dart';

class ChallengeCardWidget extends StatelessWidget {
  final Map<String, dynamic> challenge;
  const ChallengeCardWidget({super.key, required this.challenge});

  @override
  Widget build(BuildContext context) {
    final List<Color> colors = List<Color>.from(challenge['gradient']);
    final Color categoryBg = challenge['categoryBg'];
    final Color categoryText = challenge['categoryText'];

    return Container(
      height: SizeConfig.getHeight(440),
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
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.only(topLeft: Radius.circular(12), topRight: Radius.circular(16)),
                child: Image.asset(
                  challenge['image'],
                  height: SizeConfig.getHeight(210),
                  width: double.infinity,
                  fit: BoxFit.cover,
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
                    SvgPicture.asset(AppImages.calenderIcon),
                    SizedBox(width: SizeConfig.getWidth(5)),
                    Text('${challenge['days'].toString()} days', style: Theme.of(context).textTheme.bodySmall),
                  ],
                ),
                Row(
                  children: [
                    SvgPicture.asset(AppImages.communityIcon),
                    SizedBox(width: SizeConfig.getWidth(5)),
                    Text(challenge['users'].toString(), style: Theme.of(context).textTheme.bodySmall),
                  ],
                ),
                Container(
                  alignment: Alignment.center,
                  height: SizeConfig.getHeight(35),
                  padding: EdgeInsets.symmetric(horizontal: SizeConfig.getWidth(15)),
                  decoration: BoxDecoration(
                    color: challenge['isFree'] ? AppColors.white : AppColors.priceColor,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    challenge['isFree'] ? 'Free' : '\$${challenge['price']}',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(color: AppColors.black),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10),
            child: GradientButton(height: 40, text: 'Join Challenge', onPressed: () {}),
          ),
        ],
      ),
    );
  }
}
