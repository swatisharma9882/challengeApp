import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sworn_app/app/modules/home_screen/views/widgets/grid_view_widget.dart';
import 'package:sworn_app/core/themes/colors.dart';
import 'package:sworn_app/core/themes/images.dart';
import 'package:sworn_app/generated/l10n.dart';
import 'package:sworn_app/presentation/widgets/size_config.dart';

class BottomWidget extends StatelessWidget {
  const BottomWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        top: SizeConfig.getHeight(25),
        bottom: SizeConfig.getHeight(10),
        left: SizeConfig.getWidth(10),
        right: SizeConfig.getWidth(10),
      ),
      decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage(AppImages.bottomContainer), fit: BoxFit.cover),
      ),
      child: Column(
        children: [
          SizedBox(height: SizeConfig.getHeight(480), child: GridViewWidget()),
          SvgPicture.asset(
            AppImages.quotationMarkIcon,
            height: SizeConfig.getHeight(65),
            width: SizeConfig.getWidth(65),
          ),
          SizedBox(height: SizeConfig.getHeight(20)),
          Text(
            S.of(context).theJourneyOfAThousandMilesBeginsnwithASingleStep,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodySmall,
          ),
          SizedBox(height: SizeConfig.getHeight(10)),
          Divider(color: AppColors.dividerColor, thickness: 0.5, indent: 145, endIndent: 145),
          SizedBox(height: SizeConfig.getHeight(2)),
          Text(
            S.of(context).laoTzu,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(color: AppColors.textLightGrey),
          ),
        ],
      ),
    );
  }
}
