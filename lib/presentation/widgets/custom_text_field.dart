import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sworn_app/core/themes/colors.dart';
import 'package:sworn_app/presentation/widgets/size_config.dart';

class CustomTextField extends StatefulWidget {
  final String label;
  final String hintText;
  final TextEditingController controller;
  final bool isPassword;
  final TextInputType? keyboardType;
  final TextCapitalization textCapitalization;
  final AutovalidateMode autoValidateMode;
  final String? Function(String?)? validator;
  final FocusNode? focusNode;
  final FocusNode? nextFocusNode;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final bool readOnly;
  final bool enableInteractiveSelection;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final VoidCallback? onTap;
  final int? maxLines;
  final double padding;
  final double borderRadius;
  final TextStyle? hintStyle;
  final TextStyle? labelStyle;
  final TextInputAction? textInputAction;

  const CustomTextField({
    super.key,
    this.label = "",
    required this.hintText,
    required this.controller,
    this.isPassword = false,
    this.keyboardType,
    this.textCapitalization = TextCapitalization.none,
    this.autoValidateMode = AutovalidateMode.onUserInteraction,
    this.validator,
    this.focusNode,
    this.nextFocusNode,
    this.onChanged,
    this.onSubmitted,
    this.readOnly = false,
    this.enableInteractiveSelection = true,
    this.suffixIcon,
    this.prefixIcon,
    this.onTap,
    this.maxLines = 1,
    this.padding = 0,
    this.borderRadius = 8,
    this.hintStyle,
    this.labelStyle,
    this.textInputAction,
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  bool _obscureText = true;

  @override
  void initState() {
    super.initState();
    _obscureText = widget.isPassword;
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      maxLines: widget.maxLines,
      readOnly: widget.readOnly,
      enableInteractiveSelection: widget.enableInteractiveSelection,
      controller: widget.controller,
      obscureText: widget.isPassword ? _obscureText : false,
      validator: widget.validator,
      keyboardType: widget.keyboardType,
      textCapitalization: widget.textCapitalization,
      autovalidateMode: widget.autoValidateMode,
      focusNode: widget.focusNode,
      textInputAction:
          widget.textInputAction ??
          (widget.nextFocusNode != null
              ? TextInputAction.next
              : TextInputAction.done),
      onTap: widget.onTap,
      style: Theme.of(context).textTheme.titleSmall?.copyWith(
        color: AppColors.white,
        fontSize: SizeConfig.getTextSize(12),
        fontWeight: FontWeight.w400,
      ),
      onChanged: (value) {
        final trimmedValue = value.trimLeft();
        if (value != trimmedValue) {
          widget.controller.value = widget.controller.value.copyWith(
            text: trimmedValue,
            selection: TextSelection.collapsed(offset: trimmedValue.length),
          );
        }
        if (widget.onChanged != null) {
          widget.onChanged!(trimmedValue);
        }
      },
      onFieldSubmitted: (value) {
        if (widget.nextFocusNode != null) {
          FocusScope.of(context).requestFocus(widget.nextFocusNode);
        } else {
          if (widget.onSubmitted != null) {
            widget.onSubmitted!(value);
          }
        }
      },
      decoration: InputDecoration(
        isDense: true,
        contentPadding: EdgeInsets.symmetric(
          vertical: SizeConfig.getHeight(14),
          horizontal: SizeConfig.getWidth(18),
        ),
        labelText: widget.label,
        floatingLabelBehavior: FloatingLabelBehavior.auto,
        labelStyle:
            widget.labelStyle ??
            Theme.of(context).textTheme.titleSmall?.copyWith(
              color: const Color(0xffA8B9CA),
              fontSize: SizeConfig.getTextSize(12),
              fontWeight: FontWeight.w400,
            ),
        hintText: widget.hintText,
        hintStyle:
            widget.hintStyle ??
            Theme.of(context).textTheme.titleSmall?.copyWith(
              color: const Color(0xffA8B9CA),
              fontSize: SizeConfig.getTextSize(12),
              fontWeight: FontWeight.w400,
            ),
        prefixIcon: widget.prefixIcon,
        suffixIcon: widget.isPassword
            ? IconButton(
                icon: _obscureText
                    ? SvgPicture.asset(
                        'assets/icons/eye_close_icon.svg',
                        width: SizeConfig.getWidth(24),
                        height: SizeConfig.getHeight(24),
                        colorFilter: const ColorFilter.mode(
                          Colors.grey,
                          BlendMode.srcIn,
                        ),
                      )
                    : SvgPicture.asset(
                        'assets/icons/eye_open_icon.svg',
                        width: SizeConfig.getWidth(24),
                        height: SizeConfig.getHeight(24),
                        colorFilter: const ColorFilter.mode(
                          Colors.grey,
                          BlendMode.srcIn,
                        ),
                      ),
                onPressed: () {
                  setState(() {
                    _obscureText = !_obscureText;
                  });
                },
              )
            : widget.suffixIcon,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(widget.borderRadius),
          borderSide: const BorderSide(color: Color(0xff343434), width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(widget.borderRadius),
          borderSide: const BorderSide(color: Color(0xffB7B7B7), width: 1),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(widget.borderRadius),
          borderSide: const BorderSide(color: Color(0xff343434), width: 1),
        ),
        errorMaxLines: 2,
      ),
    );
  }
}
