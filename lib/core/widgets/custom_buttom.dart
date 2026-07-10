import 'package:flutter/material.dart';
import 'package:legalfiling/core/utils/app_colors.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool isDisabled;
  final double width;
  final double height;
  final double borderRadius;
  final double fontSize;
  final FontWeight fontWeight;
  final Color? backgroundColor;
  final Color? textColor;
  final Color? borderColor;
  final double borderWidth;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final double iconSpacing;
  final bool useGradient;
  final List<Color>? gradientColors;
  final Gradient? customGradient;
  final bool hasShadow;
  final double elevation;
  final Color? shadowColor;

  final double loaderSize;
  final Color? loaderColor;
  final bool isOutlined;
  final EdgeInsetsGeometry padding;
  final MainAxisAlignment mainAxisAlignment;
  final TextOverflow textOverflow;

  const CustomButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.isLoading = false,
    this.isDisabled = false,
    this.width = double.infinity,
    this.height = 35,
    this.borderRadius = 8,
    this.fontSize = 14,
    this.fontWeight = FontWeight.w600,
    this.backgroundColor,
    this.textColor,
    this.borderColor,
    this.borderWidth = 1,
    this.prefixIcon,
    this.suffixIcon,
    this.iconSpacing = 6,
    this.useGradient = false,
    this.gradientColors,
    this.customGradient,
    this.hasShadow = false,
    this.elevation = 1,
    this.shadowColor,
    this.loaderSize = 18,
    this.loaderColor,
    this.isOutlined = false,
    this.padding = const EdgeInsets.symmetric(horizontal: 12, vertical: 0),
    this.mainAxisAlignment = MainAxisAlignment.center,
    this.textOverflow = TextOverflow.ellipsis,
  });

  @override
  Widget build(BuildContext context) {
    final bool isEnabled = onPressed != null && !isDisabled && !isLoading;

    return SizedBox(
      width: width,
      height: height,
      child: ElevatedButton(
        onPressed: isEnabled ? onPressed : null,
        style: _buildButtonStyle(context),
        child: _buildChild(),
      ),
    );
  }

  ButtonStyle _buildButtonStyle(BuildContext context) {
    // final Color bgColor = backgroundColor ?? Theme.of(context).primaryColor;
    final Color disabledBgColor = backgroundColor?.withOpacity(0.5) ?? Colors.grey[300]!;
    return ElevatedButton.styleFrom(
      backgroundColor: isOutlined ? Colors.transparent : AppColors.primary,
      disabledBackgroundColor: disabledBgColor,
      foregroundColor: isOutlined ? (borderColor ?? AppColors.primary) : (textColor ?? Colors.white),
      elevation: hasShadow ? elevation : 0,
      shadowColor: shadowColor ?? Colors.black.withOpacity(0.1),
      padding: padding,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(borderRadius),
        side: isOutlined ? BorderSide(
          color: borderColor ?? AppColors.primary,
          width: borderWidth,
        )
            : BorderSide.none,
      ),

      minimumSize: Size(width, height),
    );
  }
  Widget _buildChild() {
    if (isLoading) {
      // Using staggeredDotsWave loading animation
      return LoadingAnimationWidget.staggeredDotsWave(
        color: loaderColor ?? textColor ?? Colors.white,
        size: loaderSize,
      );
    }
    if (useGradient || customGradient != null) {
      return Container(
        decoration: BoxDecoration(
          gradient: customGradient ?? LinearGradient(
            colors: gradientColors ?? [
              Colors.blue,
              Colors.purple,
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        child: _buildButtonContent(),
      );
    }

    return _buildButtonContent();
  }

  Widget _buildButtonContent() {
    if (prefixIcon == null && suffixIcon == null) {
      return Text(
        text,
        style: TextStyle(
          fontSize: fontSize,
          fontWeight: fontWeight,
          color: textColor ?? Colors.white,
        ),
        overflow: textOverflow,
      );
    }

    return Row(
      mainAxisAlignment: mainAxisAlignment,
      children: [
        if (prefixIcon != null) ...[
          prefixIcon!,
          SizedBox(width: iconSpacing),
        ],
        Flexible(
          child: Text(
            text,
            style: TextStyle(
              fontSize: fontSize,
              fontWeight: fontWeight,
              color: textColor ?? Colors.white,
            ),
            overflow: textOverflow,
          ),
        ),
        if (suffixIcon != null) ...[
          SizedBox(width: iconSpacing),
          suffixIcon!,
        ],
      ],
    );
  }
}