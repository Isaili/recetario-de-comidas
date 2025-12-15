import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final bool isLoading;
  final bool isEnabled;
  final ButtonType type;
  final IconData? icon;
  final double? width;
  final double? height;

  const CustomButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.isLoading = false,
    this.isEnabled = true,
    this.type = ButtonType.primary,
    this.icon,
    this.width,
    this.height = 48,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    Color backgroundColor;
    Color foregroundColor;
    BorderSide borderSide;

    switch (type) {
      case ButtonType.primary:
        backgroundColor = isEnabled ? colors.primary : colors.onSurface.withOpacity(0.12);
        foregroundColor = isEnabled ? colors.onPrimary : colors.onSurface.withOpacity(0.38);
        borderSide = BorderSide.none;
        break;
      case ButtonType.secondary:
        backgroundColor = Colors.transparent;
        foregroundColor = isEnabled ? colors.primary : colors.onSurface.withOpacity(0.38);
        borderSide = BorderSide(
          color: isEnabled ? colors.primary : colors.onSurface.withOpacity(0.38),
          width: 1,
        );
        break;
      case ButtonType.text:
        backgroundColor = Colors.transparent;
        foregroundColor = isEnabled ? colors.primary : colors.onSurface.withOpacity(0.38);
        borderSide = BorderSide.none;
        break;
      case ButtonType.danger:
        backgroundColor = isEnabled ? colors.error : colors.onSurface.withOpacity(0.12);
        foregroundColor = isEnabled ? colors.onError : colors.onSurface.withOpacity(0.38);
        borderSide = BorderSide.none;
        break;
    }

    final buttonStyle = ElevatedButton.styleFrom(
      backgroundColor: backgroundColor,
      foregroundColor: foregroundColor,
      disabledBackgroundColor: colors.onSurface.withOpacity(0.12),
      disabledForegroundColor: colors.onSurface.withOpacity(0.38),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: borderSide,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      minimumSize: Size(width ?? double.infinity, height!),
      elevation: type == ButtonType.text ? 0 : 1,
    );

    final textStyle = theme.textTheme.labelLarge?.copyWith(
      fontWeight: FontWeight.w600,
      color: foregroundColor,
    );

    Widget child = isLoading
        ? SizedBox(
            width: 24,
            height: 24,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              valueColor: AlwaysStoppedAnimation<Color>(foregroundColor),
            ),
          )
        : Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[
                Icon(icon, size: 20),
                const SizedBox(width: 8),
              ],
              Text(
                text,
                style: textStyle,
                textAlign: TextAlign.center,
              ),
            ],
          );

    return ElevatedButton(
      onPressed: isEnabled && !isLoading ? onPressed : null,
      style: buttonStyle,
      child: child,
    );
  }
}

enum ButtonType { primary, secondary, text, danger }