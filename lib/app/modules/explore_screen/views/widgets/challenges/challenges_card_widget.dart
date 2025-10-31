import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:shimmer_animation/shimmer_animation.dart';
import 'package:sworn_app/core/themes/colors.dart';
import 'package:sworn_app/core/themes/images.dart';
import 'package:sworn_app/core/utils/helpers.dart';
import 'package:sworn_app/data/model/response_model/challenge_list_response.dart';
import 'package:sworn_app/presentation/widgets/size_config.dart';
import 'package:sworn_app/presentation/widgets/gradient_button.dart';

class ChallengeCardWidget extends StatelessWidget {
  final ChallengeData challenge;
  final VoidCallback? joinFree;
  final VoidCallback? joinPaid;
  const ChallengeCardWidget({super.key, required this.challenge, this.joinFree, this.joinPaid});

  @override
  Widget build(BuildContext context) {
    final List<Color> colors =
        challenge.gradient ?? [Color(0xFFFFFFFF).withValues(alpha: 0.15), Color(0xFFBF00FF).withValues(alpha: 0.15)];
    final Color categoryBg = challenge.categoryBg ?? Colors.black;
    final Color categoryText = challenge.categoryText ?? Colors.white;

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
              ClipRRect(
                borderRadius: const BorderRadius.only(topLeft: Radius.circular(12), topRight: Radius.circular(16)),
                child: CachedNetworkImage(
                  imageUrl: challenge.image,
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
                    child: Container(height: SizeConfig.getHeight(210), width: double.infinity, color: AppColors.grey),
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
                right: SizeConfig.getWidth(15),
                child: Container(
                  alignment: Alignment.center,
                  height: SizeConfig.getHeight(30),
                  padding: EdgeInsets.symmetric(horizontal: SizeConfig.getWidth(15)),
                  decoration: BoxDecoration(color: categoryBg, borderRadius: BorderRadius.circular(20)),
                  child: Text(
                    challenge.challengeCategory?.content ?? '',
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
                  challenge.title,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
                ),
                SvgPicture.asset(AppImages.shareIcon),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 5),
            child: Text(
              challenge.description,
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
                    Text('${challenge.duration.toString()} days', style: Theme.of(context).textTheme.bodySmall),
                  ],
                ),
                Row(
                  children: [
                    SvgPicture.asset(AppImages.communityIcon),
                    SizedBox(width: SizeConfig.getWidth(5)),
                    Text(challenge.totalParticipants.toString(), style: Theme.of(context).textTheme.bodySmall),
                  ],
                ),
                Container(
                  alignment: Alignment.center,
                  height: SizeConfig.getHeight(35),
                  padding: EdgeInsets.symmetric(horizontal: SizeConfig.getWidth(15)),
                  decoration: BoxDecoration(
                    color: challenge.paidChallenge != 'paid' ? AppColors.white : AppColors.priceColor,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    challenge.paidChallenge != 'paid' ? 'Free' : '\$${challenge.amount ?? 0}',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(color: AppColors.black),
                  ),
                ),
              ],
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
                    Text(Helpers().formatDate(challenge.startDate), style: Theme.of(context).textTheme.bodySmall),
                    Text(
                      '${challenge.payout}-based payout.',
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(color: Color(0xffBEBEBE)),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 20),
            child: GradientButton(
              height: 40,
              text: 'Join Challenge',
              onPressed: () {
                if (challenge.paidChallenge == 'paid') {
                  joinPaid?.call();
                } else {
                  joinFree?.call();
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
