import 'package:flutter/material.dart';
import '../utils/responsive_utils.dart';
import '../utils/constants.dart';

/// Professional card widget with customizable elevation and styling
class AppCard extends StatelessWidget {
  final Widget child;
  final EdgeInsets padding;
  final EdgeInsets margin;
  final Color? backgroundColor;
  final double borderRadius;
  final double elevation;
  final Border? border;
  final Color? shadowColor;
  final VoidCallback? onTap;
  final bool clickable;

  const AppCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(AppSpacing.lg),
    this.margin = EdgeInsets.zero,
    this.backgroundColor,
    this.borderRadius = 12,
    this.elevation = 2,
    this.border,
    this.shadowColor,
    this.onTap,
    this.clickable = false,
  });

  @override
  Widget build(BuildContext context) {
    final card = Card(
      elevation: elevation,
      shadowColor: shadowColor,
      color: backgroundColor ?? Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(borderRadius),
        side: border?.top ?? BorderSide.none,
      ),
      child: Padding(
        padding: padding,
        child: child,
      ),
    );

    if (clickable && onTap != null) {
      return Container(
        margin: margin,
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(borderRadius),
            child: card,
          ),
        ),
      );
    }

    return Container(
      margin: margin,
      child: card,
    );
  }
}

/// Container with custom styling
class StyledContainer extends StatelessWidget {
  final Widget child;
  final Color? backgroundColor;
  final double borderRadius;
  final double elevation;
  final EdgeInsets padding;
  final EdgeInsets margin;
  final Border? border;
  final List<BoxShadow>? boxShadow;
  final Gradient? gradient;

  const StyledContainer({
    super.key,
    required this.child,
    this.backgroundColor,
    this.borderRadius = 12,
    this.elevation = 0,
    this.padding = const EdgeInsets.all(AppSpacing.lg),
    this.margin = EdgeInsets.zero,
    this.border,
    this.boxShadow,
    this.gradient,
  });

  @override
  Widget build(BuildContext context) {
    List<BoxShadow> shadows = [];
    if (elevation > 0) {
      if (elevation <= 4) {
        shadows = AppShadow.smallList();
      } else if (elevation <= 8) {
        shadows = AppShadow.mediumList();
      } else {
        shadows = AppShadow.largeList();
      }
    }
    if (boxShadow != null) {
      shadows = boxShadow!;
    }

    return Container(
      margin: margin,
      padding: padding,
      decoration: BoxDecoration(
        color: gradient == null ? (backgroundColor ?? Colors.white) : null,
        gradient: gradient,
        borderRadius: BorderRadius.circular(borderRadius),
        border: border,
        boxShadow: shadows,
      ),
      child: child,
    );
  }
}

/// Section header with optional action button
class SectionHeader extends StatelessWidget {
  final String title;
  final String? actionText;
  final VoidCallback? onActionPressed;
  final TextStyle? titleStyle;
  final EdgeInsets padding;

  const SectionHeader({
    super.key,
    required this.title,
    this.actionText,
    this.onActionPressed,
    this.titleStyle,
    this.padding = const EdgeInsets.symmetric(
      horizontal: AppSpacing.lg,
      vertical: AppSpacing.md,
    ),
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: titleStyle ??
                const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: Colors.black87,
                ),
          ),
          if (actionText != null && onActionPressed != null)
            GestureDetector(
              onTap: onActionPressed,
              child: Text(
                actionText!,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppConstants.primaryGreen,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// Divider with optional text
class CustomDivider extends StatelessWidget {
  final String? text;
  final Color? color;
  final double height;
  final double thickness;
  final EdgeInsets padding;

  const CustomDivider({
    super.key,
    this.text,
    this.color,
    this.height = 16,
    this.thickness = 1,
    this.padding = const EdgeInsets.symmetric(vertical: AppSpacing.lg),
  });

  @override
  Widget build(BuildContext context) {
    if (text == null) {
      return Padding(
        padding: padding,
        child: Divider(
          color: color ?? Colors.grey.shade300,
          height: height,
          thickness: thickness,
        ),
      );
    }

    return Padding(
      padding: padding,
      child: Row(
        children: [
          Expanded(
            child: Divider(
              color: color ?? Colors.grey.shade300,
              thickness: thickness,
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
            child: Text(
              text!,
              style: TextStyle(
                color: Colors.grey.shade600,
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Expanded(
            child: Divider(
              color: color ?? Colors.grey.shade300,
              thickness: thickness,
            ),
          ),
        ],
      ),
    );
  }
}

/// Expandable container
class ExpandableContainer extends StatefulWidget {
  final String title;
  final Widget child;
  final bool initiallyExpanded;
  final IconData expandIcon;
  final VoidCallback? onExpanded;
  final VoidCallback? onCollapsed;

  const ExpandableContainer({
    super.key,
    required this.title,
    required this.child,
    this.initiallyExpanded = false,
    this.expandIcon = Icons.expand_more,
    this.onExpanded,
    this.onCollapsed,
  });

  @override
  State<ExpandableContainer> createState() => _ExpandableContainerState();
}

class _ExpandableContainerState extends State<ExpandableContainer>
    with SingleTickerProviderStateMixin {
  late bool _isExpanded;
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _isExpanded = widget.initiallyExpanded;
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    if (_isExpanded) {
      _animationController.forward();
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        children: [
          GestureDetector(
            onTap: () {
              setState(() {
                _isExpanded = !_isExpanded;
              });
              if (_isExpanded) {
                _animationController.forward();
                widget.onExpanded?.call();
              } else {
                _animationController.reverse();
                widget.onCollapsed?.call();
              }
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      widget.title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                  RotationTransition(
                    turns: Tween(begin: 0.0, end: 0.5)
                        .animate(_animationController),
                    child: Icon(widget.expandIcon),
                  ),
                ],
              ),
            ),
          ),
          ClipRect(
            child: SizeTransition(
              sizeFactor: CurvedAnimation(
                parent: _animationController,
                curve: Curves.easeInOut,
              ),
              child: Padding(
                padding: const EdgeInsets.only(top: AppSpacing.md),
                child: widget.child,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Badge widget for displaying counts/statuses
class AppBadge extends StatelessWidget {
  final dynamic content;
  final Color? backgroundColor;
  final Color? textColor;
  final double size;
  final TextStyle? textStyle;

  const AppBadge({
    super.key,
    required this.content,
    this.backgroundColor,
    this.textColor,
    this.size = 24,
    this.textStyle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: backgroundColor ?? AppConstants.primaryGreen,
        shape: BoxShape.circle,
      ),
      child: Center(
        child: Text(
          content.toString(),
          style: textStyle ??
              TextStyle(
                color: textColor ?? Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
        ),
      ),
    );
  }
}

/// Info box for displaying informational messages
class InfoBox extends StatelessWidget {
  final String message;
  final InfoBoxType type;
  final VoidCallback? onDismiss;
  final Widget? icon;

  const InfoBox({
    super.key,
    required this.message,
    this.type = InfoBoxType.info,
    this.onDismiss,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final colors = {
      InfoBoxType.info: Colors.blue.shade100,
      InfoBoxType.success: Colors.green.shade100,
      InfoBoxType.warning: Colors.orange.shade100,
      InfoBoxType.error: Colors.red.shade100,
    };

    final textColors = {
      InfoBoxType.info: Colors.blue.shade800,
      InfoBoxType.success: Colors.green.shade800,
      InfoBoxType.warning: Colors.orange.shade800,
      InfoBoxType.error: Colors.red.shade800,
    };

    final icons = {
      InfoBoxType.info: Icons.info_outline,
      InfoBoxType.success: Icons.check_circle_outline,
      InfoBoxType.warning: Icons.warning_amber,
      InfoBoxType.error: Icons.error_outline,
    };

    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: colors[type],
        borderRadius: BorderRadius.circular(AppBorderRadius.md),
        border: Border.all(
          color: textColors[type]!,
          width: 1,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          icon ??
              Icon(
                icons[type],
                color: textColors[type],
                size: 20,
              ),
          const SizedBox(width: AppSpacing.lg),
          Expanded(
            child: Text(
              message,
              style: TextStyle(
                color: textColors[type],
                fontSize: 13,
                fontWeight: FontWeight.w500,
                height: 1.5,
              ),
            ),
          ),
          if (onDismiss != null) ...[
            const SizedBox(width: AppSpacing.md),
            GestureDetector(
              onTap: onDismiss,
              child: Icon(
                Icons.close,
                color: textColors[type],
                size: 18,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

enum InfoBoxType { info, success, warning, error }
