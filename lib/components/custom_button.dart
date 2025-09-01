import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final Color? backgroundColor;
  final Color? textColor;
  final double? width;
  final double? height;
  final double borderRadius;
  final EdgeInsetsGeometry? padding;
  final TextStyle? textStyle;
  final Widget? icon;
  final bool isLoading;
  final Color? borderColor;
  final double borderWidth;
  final ButtonType buttonType;
  final double elevation;

  const CustomButton({
    Key? key,
    required this.text,
    this.onPressed,
    this.backgroundColor,
    this.textColor,
    this.width,
    this.height,
    this.borderRadius = 8.0,
    this.padding,
    this.textStyle,
    this.icon,
    this.isLoading = false,
    this.borderColor,
    this.borderWidth = 1.0,
    this.buttonType = ButtonType.filled,
    this.elevation = 2.0,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    // Default colors based on button type
    Color defaultBackgroundColor;
    Color defaultTextColor;

    switch (buttonType) {
      case ButtonType.filled:
        defaultBackgroundColor = backgroundColor ?? theme.primaryColor;
        defaultTextColor = textColor ?? Colors.white;
        break;
      case ButtonType.outlined:
        defaultBackgroundColor = backgroundColor ?? Colors.transparent;
        defaultTextColor = textColor ?? theme.primaryColor;
        break;
      case ButtonType.text:
        defaultBackgroundColor = backgroundColor ?? Colors.transparent;
        defaultTextColor = textColor ?? theme.primaryColor;
        break;
    }

    return SizedBox(
      width: width,
      height: height ?? 48.0,
      child: Material(
        color: defaultBackgroundColor,
        elevation: buttonType == ButtonType.filled ? elevation : 0,
        borderRadius: BorderRadius.circular(borderRadius),
        child: InkWell(
          onTap: isLoading ? null : onPressed,
          borderRadius: BorderRadius.circular(borderRadius),
          child: Container(
            padding: padding ?? const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(borderRadius),
              border: _getBorder(defaultTextColor),
            ),
            child: _buildButtonContent(defaultTextColor),
          ),
        ),
      ),
    );
  }

  Border? _getBorder(Color defaultTextColor) {
    if (buttonType == ButtonType.outlined) {
      return Border.all(
        color: borderColor ?? defaultTextColor,
        width: borderWidth,
      );
    }
    return null;
  }

  Widget _buildButtonContent(Color defaultTextColor) {
    if (isLoading) {
      return Center(
        child: SizedBox(
          width: 20,
          height: 20,
          child: CircularProgressIndicator(
            strokeWidth: 2,
            valueColor: AlwaysStoppedAnimation<Color>(defaultTextColor),
          ),
        ),
      );
    }

    final textWidget = Text(
      text,
      style: (textStyle ?? const TextStyle()).copyWith(
        color: defaultTextColor,
        fontWeight: FontWeight.w600,
      ),
      textAlign: TextAlign.center,
    );

    if (icon != null) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          icon!,
          const SizedBox(width: 8),
          textWidget,
        ],
      );
    }

    return Center(child: textWidget);
  }
}

enum ButtonType {
  filled,
  outlined,
  text,
}