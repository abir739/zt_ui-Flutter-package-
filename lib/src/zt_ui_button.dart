import 'package:flutter/material.dart';

enum ZtButtonType { info, success, warning, error }

class ZTUIButton extends StatelessWidget {
  final ZtButtonType type;
  final String label;
  final bool isLoading;
  final VoidCallback? onPressed;
  final IconData? leadingIcon;
  final double? width;

  const ZTUIButton({
    super.key,
    required this.type,
    required this.label,
    this.isLoading = false,
    this.onPressed,
    this.leadingIcon,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final (bg, fg) = _colorsForType(type, colorScheme);
    final disabled = onPressed == null || isLoading;

    return ConstrainedBox(
      constraints: BoxConstraints(minWidth: width ?? 160),
      child: ElevatedButton(
        onPressed: disabled ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: bg,
          foregroundColor: fg,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 200),
          child: isLoading
              ? SizedBox(
                  key: const ValueKey('loading'),
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation<Color>(fg),
                  ),
                )
              : Row(
                  key: const ValueKey('content'),
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (leadingIcon != null) ...[
                      Icon(leadingIcon, size: 18),
                      const SizedBox(width: 8),
                    ],
                    Flexible(
                      child: Text(
                        label,
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                    ),
                  ],
                ),
        ),
      ),
    );
  }

  (Color, Color) _colorsForType(ZtButtonType type, ColorScheme scheme) {
    switch (type) {
      case ZtButtonType.info:
        return (scheme.primary, scheme.onPrimary);
      case ZtButtonType.success:
        return (Colors.teal, Colors.white);
      case ZtButtonType.warning:
        return (Colors.amber.shade700, Colors.black);
      case ZtButtonType.error:
        return (scheme.error, scheme.onError);
    }
  }
}
