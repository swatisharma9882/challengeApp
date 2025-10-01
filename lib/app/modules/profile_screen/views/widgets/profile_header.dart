import 'package:flutter/material.dart';
import 'package:sworn_app/core/themes/colors.dart';

import 'package:sworn_app/presentation/widgets/size_config.dart';

class ProfileHeader extends StatelessWidget {
  final String name;
  final String rankAndPoints;
  final String? profileImage;
  final List<Widget>? actions;

  const ProfileHeader({super.key, required this.name, required this.rankAndPoints, this.profileImage, this.actions});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        CircleAvatar(
          radius: 25,
          backgroundColor: Colors.grey[300],
          backgroundImage: profileImage != null ? NetworkImage(profileImage!) : null,
          child: profileImage == null ? Icon(Icons.person, size: 40, color: Colors.grey[600]) : null,
        ),
        SizedBox(width: SizeConfig.getWidth(10)),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium?.copyWith(color: AppColors.white, fontWeight: FontWeight.w600),
              ),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      rankAndPoints,
                      style: Theme.of(
                        context,
                      ).textTheme.bodyMedium?.copyWith(color: AppColors.white, fontWeight: FontWeight.w300),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  if (actions != null) ...actions!,
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
