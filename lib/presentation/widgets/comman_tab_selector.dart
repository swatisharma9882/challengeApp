import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:sworn_app/core/themes/colors.dart';
import 'package:sworn_app/presentation/widgets/size_config.dart';

class CustomTabSelector extends StatelessWidget {
  final RxInt selectedIndex;
  final List<Map<String, String>> tabs;
  final double verticalPadding;
  final double horizontalPadding;
  final Color selectedColor;
  final Color unselectedColor;
  final double borderRadius;
  final bool showIcon;

  // Add this callback
  final Function(int index)? onTabSelected;

  const CustomTabSelector({
    super.key,
    required this.selectedIndex,
    required this.tabs,
    this.verticalPadding = 8,
    this.horizontalPadding = 16,
    this.selectedColor = AppColors.primaryLight,
    this.unselectedColor = Colors.transparent,
    this.borderRadius = 25,
    this.showIcon = true,
    this.onTabSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: const Color.fromRGBO(255, 255, 255, 0.51), width: 0.5),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Obx(() {
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: List.generate(tabs.length, (index) {
            final tab = tabs[index];
            final isSelected = selectedIndex.value == index;

            return GestureDetector(
              onTap: () {
                selectedIndex.value = index;       // update selected index
                onTabSelected?.call(index);        // call callback if provided
              },
              child: Container(
                margin: EdgeInsets.symmetric(vertical: SizeConfig.getHeight(5)),
                padding: EdgeInsets.symmetric(
                  horizontal: SizeConfig.getWidth(13),
                  vertical: SizeConfig.getHeight(8),
                ),
                decoration: BoxDecoration(
                  color: isSelected ? selectedColor : unselectedColor,
                  borderRadius: BorderRadius.circular(25),
                  border: isSelected
                      ? Border.all(color: const Color.fromRGBO(255, 255, 255, 0.51), width: 0.5)
                      : null,
                ),
                child: Row(
                  children: [
                    if (showIcon && tab['selectedIcon'] != null && tab['unselectedIcon'] != null)
                      SvgPicture.asset(
                        isSelected ? tab['selectedIcon']! : tab['unselectedIcon']!,
                        height: 20,
                        width: 20,
                      ),
                    if (showIcon) SizedBox(width: 10),
                    Text(
                      tab['title'] ?? '',
                      style: TextStyle(
                        color: isSelected ? Colors.white : Colors.grey[400],
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        );
      }),
    );
  }
}

