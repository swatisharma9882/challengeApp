import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class PayoutStructureWidget extends StatelessWidget {
  final String value;
  final String groupValue;
  final String text;
  final String headingText;
  final String icon;
  final ValueChanged<String> onChanged;
  final Color selectedBackgroundColor;
  final Color unselectedBackgroundColor;
  final Color selectedBorderColor;
  final Color unselectedBorderColor;
  final Color selectedRadioColor;
  final Color unselectedRadioColor;
  final Color textColor;

  const PayoutStructureWidget({
    super.key,
    required this.value,
    required this.groupValue,
    required this.text,
    required this.headingText,
    required this.icon,
    required this.onChanged,
    this.selectedBackgroundColor = Colors.white,
    this.unselectedBackgroundColor = Colors.transparent,
    this.selectedBorderColor = Colors.white,
    this.unselectedBorderColor = Colors.white,
    this.selectedRadioColor = Colors.black,
    this.unselectedRadioColor = Colors.white,
    this.textColor = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    final bool isSelected = value == groupValue;

    return GestureDetector(
      onTap: () => onChanged(value),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
        decoration: BoxDecoration(
          color: isSelected ? selectedBackgroundColor : unselectedBackgroundColor,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: isSelected ? selectedBorderColor : unselectedBorderColor, width: 1.5),
        ),
        child: Row(
          children: [
            RadioGroup<String>(
              groupValue: groupValue,
              onChanged: (val) => onChanged(val!),
              child: Radio<String>(value: value,
                  activeColor: isSelected ? selectedRadioColor : unselectedRadioColor),
            ),

            const SizedBox(width: 2),
            SvgPicture.asset(
              icon,
              colorFilter: ColorFilter.mode(isSelected ? selectedRadioColor : unselectedRadioColor, BlendMode.srcIn),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: '$headingText\n',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: isSelected ? selectedRadioColor : textColor,
                      ),
                    ),
                    TextSpan(
                      text: text,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontWeight: FontWeight.w300,
                        color: isSelected ? selectedRadioColor : textColor,
                      ),
                    ),
                  ],
                ),
                softWrap: true,
                overflow: TextOverflow.visible,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
