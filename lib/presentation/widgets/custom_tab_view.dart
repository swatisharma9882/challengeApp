import 'package:flutter/material.dart';
import 'package:sworn_app/core/themes/colors.dart';
import 'package:sworn_app/presentation/widgets/size_config.dart';


class CustomTabs extends StatelessWidget {
  final List<String> tabs;
  final int selectedIndex;
  final ValueChanged<int> onChanged;

  const CustomTabs({
    super.key,
    required this.tabs,
    required this.selectedIndex,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: SizeConfig.getWidth(8),
        vertical: SizeConfig.getHeight(6),
      ),
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(27),
        border: Border.all(
          color: const Color.fromRGBO(255, 255, 255, 0.51),
          width: 0.5,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: List.generate(tabs.length, (index) {
          final bool isSelected = selectedIndex == index;
          return Padding(
            padding: EdgeInsets.symmetric(horizontal: SizeConfig.getWidth(4)),
            child: InkWell(
              borderRadius: BorderRadius.circular(25),
              onTap: () => onChanged(index), // fixed comma
              child: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: SizeConfig.getWidth(16),
                  vertical: SizeConfig.getHeight(10),
                ),
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.yellowLight : Colors.transparent,
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Text(
                  tabs[index],
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    color: AppColors.white,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w300,
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}

