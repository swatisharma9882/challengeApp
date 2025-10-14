import 'package:flutter/material.dart';
import 'package:sworn_app/core/themes/colors.dart';
import 'package:sworn_app/generated/l10n.dart';
import 'package:sworn_app/presentation/widgets/size_config.dart';

class PlanCard extends StatelessWidget {
  final String title;
  final String? subtitle;
  final List<String> features;
  final String? sectionTitle;
  final bool isRecommended;
  final Gradient? titleGradient;
  final Gradient? badgeGradient;
  final Gradient? textGradient;

  const PlanCard({
    super.key,
    required this.title,
    this.subtitle,
    required this.features,
    this.sectionTitle,
    this.isRecommended = false,
    this.titleGradient,
    this.badgeGradient,
    this.textGradient,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: SizeConfig.getHeight(10), horizontal: SizeConfig.getWidth(20)),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Colors.white.withValues(alpha: 0.05), Theme.of(context).primaryColor.withValues(alpha: 0.3)],
          stops: const [0.0, 1.0],
        ),
        border: title == 'Basic' ? null : Border.all(color: const Color(0xFFFFB347), width: 3),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Padding(
                padding: EdgeInsets.only(left: SizeConfig.getWidth(20), top: SizeConfig.getHeight(20)),
                child: titleGradient != null
                    ? ShaderMask(
                        shaderCallback: (bounds) => titleGradient!.createShader(bounds),
                        child: Text(
                          title,
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
                        ),
                      )
                    : Text(
                        title,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
                      ),
              ),

              Padding(
                padding: EdgeInsets.only(top: SizeConfig.getHeight(15)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    if (isRecommended)
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: SizeConfig.getWidth(20),
                          vertical: SizeConfig.getWidth(8),
                        ),
                        decoration: BoxDecoration(
                          gradient: badgeGradient,
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(100),
                            bottomLeft: Radius.circular(100),
                          ),
                        ),
                        child: Text(S.of(context).recommended, style: Theme.of(context).textTheme.bodySmall),
                      ),
                    if (subtitle != null) ...[
                      SizedBox(height: SizeConfig.getHeight(5)),
                      Padding(
                        padding: EdgeInsets.only(right: SizeConfig.getWidth(20)),
                        child: Text.rich(
                          TextSpan(
                            children: [
                              TextSpan(
                                text: subtitle,
                                style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w600),
                              ),
                              if (subtitle == '\$6.99')
                                WidgetSpan(
                                  alignment: PlaceholderAlignment.top,
                                  child: Text(
                                    S.of(context).month,
                                    style: Theme.of(context).textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w300),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
          if (title == 'Basic') ...[
            for (final feature in features.take(2)) _buildBulletPoint(feature, context),

            if (sectionTitle != null)
              Padding(
                padding: EdgeInsets.only(
                  left: SizeConfig.getWidth(20),
                  right: SizeConfig.getWidth(20),
                  top: SizeConfig.getHeight(14),
                  bottom: SizeConfig.getHeight(8),
                ),
                child: Text(
                  sectionTitle!,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w600),
                ),
              ),

            for (final feature in features.skip(2)) _buildBulletPoint(feature, context),

            SizedBox(height: SizeConfig.getHeight(20)),
          ] else ...[
            if (sectionTitle != null)
              Padding(
                padding: EdgeInsets.only(
                  left: SizeConfig.getWidth(20),
                  right: SizeConfig.getWidth(20),
                  top: SizeConfig.getHeight(12),
                  bottom: SizeConfig.getHeight(8),
                ),
                child: Text(
                  sectionTitle!,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w600),
                ),
              ),
            for (final feature in features) _buildBulletPoint(feature, context),
          ],

          if (isRecommended && textGradient != null)
            Padding(
              padding: EdgeInsets.symmetric(horizontal: SizeConfig.getWidth(20), vertical: SizeConfig.getHeight(20)),
              child: ShaderMask(
                shaderCallback: (bounds) => textGradient!.createShader(bounds),
                child: Text(
                  S.of(context).startYour15dayFreeTrialToday,
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w600),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildBulletPoint(String text, BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: SizeConfig.getWidth(25),
        right: SizeConfig.getWidth(25),
        top: SizeConfig.getHeight(6),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "• ",
            style: Theme.of(
              context,
            ).textTheme.labelSmall?.copyWith(color: AppColors.textPointer, fontWeight: FontWeight.w300),
          ),
          Expanded(
            child: Text(
              text,
              style: Theme.of(
                context,
              ).textTheme.labelSmall?.copyWith(color: AppColors.textPointer, fontWeight: FontWeight.w300),
            ),
          ),
        ],
      ),
    );
  }
}
