import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sworn_app/app/modules/questions_screen/controllers/questions_screen_controller.dart';
import 'package:sworn_app/core/themes/colors.dart';
import 'package:sworn_app/presentation/widgets/size_config.dart';

class CustomDropdown extends GetView<QuestionsScreenController> {
  final String hint;
  final String? value;
  final List<String> items;
  final ValueChanged<String?> onChanged;
  final Color? backgroundColor;
  final Color? borderColor;
  final Color? textColor;
  final double? borderRadius;

  const CustomDropdown({
    super.key,
    required this.hint,
    required this.value,
    required this.items,
    required this.onChanged,
    this.backgroundColor,
    this.borderColor,
    this.textColor,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: controller.toggleDropdown,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: SizeConfig.getWidth(10), vertical: SizeConfig.getHeight(12)),
              decoration: BoxDecoration(
                color: backgroundColor ?? Colors.transparent,
                border: Border.all(color: borderColor ?? Colors.white.withValues(alpha: 0.3)),
                borderRadius: BorderRadius.circular(borderRadius ?? 8),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      value ?? hint,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        color: textColor ?? AppColors.white,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  AnimatedRotation(
                    turns: controller.isOpen.value ? 0.5 : 0,
                    duration: const Duration(milliseconds: 200),
                    child: Icon(Icons.keyboard_arrow_down, color: textColor ?? AppColors.white),
                  ),
                ],
              ),
            ),
          ),

          if (controller.isOpen.value)
            Container(
              margin: EdgeInsets.only(top: SizeConfig.getHeight(5)),
              decoration: BoxDecoration(
                color: backgroundColor ?? AppColors.black,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.white.withValues(alpha: 0.3)),
              ),
              child: Column(
                children: items.map((item) {
                  return GestureDetector(
                    onTap: () {
                      onChanged(item);
                      controller.closeDropdown();
                    },
                    child: Container(
                      width: SizeConfig.screenWidth,
                      padding: EdgeInsets.symmetric(
                        horizontal: SizeConfig.getWidth(16),
                        vertical: SizeConfig.getHeight(10),
                      ),
                      child: Text(
                        item,
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          color: textColor ?? AppColors.white,
                          fontWeight: item == value ? FontWeight.bold : FontWeight.w500,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),

          if (controller.errorMessage.isNotEmpty)
            Padding(
              padding: EdgeInsets.only(top: SizeConfig.getHeight(5)),
              child: Text(
                controller.errorMessage.value,
                style: Theme.of(
                  context,
                ).textTheme.titleSmall?.copyWith(color: AppColors.error, fontWeight: FontWeight.w600),
              ),
            ),
        ],
      );
    });
  }
}
