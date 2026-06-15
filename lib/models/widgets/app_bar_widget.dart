import 'package:flutter/material.dart';
import '../utils/constants.dart';
import '../utils/responsive_utils.dart';

/// Professional custom app bar for consistent header design
class AppBarWidget extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final Widget? titleWidget;
  final List<Widget>? actions;
  final Widget? leading;
  final bool showBackButton;
  final bool centerTitle;
  final VoidCallback? onBackPressed;
  final Color? backgroundColor;
  final double elevation;
  final bool showShadow;
  final PreferredSizeWidget? bottom;
  final TextStyle? titleStyle;

  const AppBarWidget({
    super.key,
    this.title,
    this.titleWidget,
    this.actions,
    this.leading,
    this.showBackButton = true,
    this.centerTitle = true,
    this.onBackPressed,
    this.backgroundColor,
    this.elevation = 0,
    this.showShadow = true,
    this.bottom,
    this.titleStyle,
  });

  @override
  Size get preferredSize =>
      Size.fromHeight(kToolbarHeight + (bottom?.preferredSize.height ?? 0));

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: titleWidget ?? (title != null ? Text(title!) : null),
      centerTitle: centerTitle,
      leading: showBackButton
          ? leading ??
                IconButton(
                  icon: const Icon(Icons.arrow_back_ios),
                  onPressed: onBackPressed ?? () => Navigator.pop(context),
                )
          : leading,
      actions: actions,
      backgroundColor: backgroundColor ?? Colors.white,
      foregroundColor: Colors.black,
      elevation: showShadow ? elevation : 0,
      bottom: bottom,
      titleTextStyle:
          titleStyle ??
          const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
      shape: showShadow
          ? Border(
              bottom: BorderSide(color: Colors.grey.withOpacity(0.1), width: 1),
            )
          : null,
    );
  }
}

/// Bottom app bar for navigation
class CustomBottomAppBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;
  final List<BottomAppBarItem> items;
  final Color? backgroundColor;
  final Color? selectedColor;
  final Color? unselectedColor;

  const CustomBottomAppBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
    required this.items,
    this.backgroundColor,
    this.selectedColor,
    this.unselectedColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: backgroundColor ?? Colors.white,
        border: Border(
          top: BorderSide(color: Colors.grey.withOpacity(0.1), width: 1),
        ),
        boxShadow: AppShadow.smallList(),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 70,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: List.generate(
              items.length,
              (index) => _BottomNavItem(
                item: items[index],
                isSelected: currentIndex == index,
                onTap: () => onTap(index),
                selectedColor: selectedColor ?? AppConstants.primaryGreen,
                unselectedColor: unselectedColor ?? Colors.grey,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Individual bottom navigation bar item
class BottomAppBarItem {
  final IconData icon;
  final String label;
  final IconData? selectedIcon;

  BottomAppBarItem({
    required this.icon,
    required this.label,
    this.selectedIcon,
  });
}

class _BottomNavItem extends StatelessWidget {
  final BottomAppBarItem item;
  final bool isSelected;
  final VoidCallback onTap;
  final Color selectedColor;
  final Color unselectedColor;

  const _BottomNavItem({
    required this.item,
    required this.isSelected,
    required this.onTap,
    required this.selectedColor,
    required this.unselectedColor,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            item.selectedIcon != null && isSelected
                ? item.selectedIcon!
                : item.icon,
            color: isSelected ? selectedColor : unselectedColor,
            size: 24,
          ),
          const SizedBox(height: 4),
          Text(
            item.label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
              color: isSelected ? selectedColor : unselectedColor,
            ),
          ),
        ],
      ),
    );
  }
}
