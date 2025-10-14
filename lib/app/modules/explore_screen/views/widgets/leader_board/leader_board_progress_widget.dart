import 'package:flutter/material.dart';
import 'package:sworn_app/core/themes/colors.dart';
import 'package:sworn_app/presentation/widgets/gradient_progress_indicator_widget.dart';
import 'package:sworn_app/presentation/widgets/gradient_text.dart';
import 'package:sworn_app/presentation/widgets/size_config.dart';

class LeaderboardProgressWidget extends StatelessWidget {
  final Map<String, dynamic> user;
  final double totalPrice;

  const LeaderboardProgressWidget({
    super.key,
    required this.user,
    required this.totalPrice,
  });

  @override
  Widget build(BuildContext context) {
    final userPrice = (user['price'] as num).toDouble();
    final pricePercent = (userPrice / totalPrice * 100).toStringAsFixed(0);
    final progressValue = userPrice / totalPrice;

    return Row(
      children: [
        Container(
          width: SizeConfig.getWidth(53),
          height: SizeConfig.getHeight(53),
          decoration: const BoxDecoration(shape: BoxShape.circle),
          child: Image.asset(user['image']),
        ),
        SizedBox(width: SizeConfig.getWidth(15)),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    user['name'],
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(color: const Color(0xffBEBEBE)),
                  ),
                  const SizedBox(width: 4),
                  Text(
                    '$pricePercent%',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(color: const Color(0xffBEBEBE)),
                  ),
                  const Spacer(),
                  GradientText(
                    '\$${userPrice.toString()}',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(fontWeight: FontWeight.w600),
                    gradient: AppColors.textGradient,
                  ),
                ],
              ),
              SizedBox(height: SizeConfig.getHeight(8)),
              GradientProgressIndicatorWidget(
                value: progressValue,
                backgroundColor: const Color(0xff545454),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
