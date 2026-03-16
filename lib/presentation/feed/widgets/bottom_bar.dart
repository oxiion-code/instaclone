import 'package:flutter/material.dart';
import 'package:instaclone/core/utils/app_snack_bar.dart';

class InstagramBottomNavBar extends StatefulWidget {
  const InstagramBottomNavBar({super.key});

  @override
  State<InstagramBottomNavBar> createState() => _InstagramBottomNavBarState();
}

class _InstagramBottomNavBarState extends State<InstagramBottomNavBar> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    // Exactly like Instagram:
    // Light: white background, black icons, #DBDBDB border
    // Dark: #000000 background, white icons, #262626 border
    final Color bgColor = isDark ? Colors.black : Colors.white;
    final Color iconColor = isDark ? Colors.white : Colors.black;
    final Color borderColor =
    isDark ? const Color(0xFF262626) : const Color(0xFFDBDBDB);
    final Color profileBorderColor =
    isDark ? Colors.white : Colors.black;

    return Container(
      decoration: BoxDecoration(
        color: bgColor,
        border: Border(
          top: BorderSide(color: borderColor, width: 0.5),
        ),
      ),
      child: SafeArea(
        child: SizedBox(
          height: 50,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _NavItem(
                index: 0,
                selectedIndex: _selectedIndex,
                defaultIcon: 'assets/icon/home.png',
                activeIcon: 'assets/icon/home_filled.png',
                iconColor: iconColor,
                onTap: (i){
                  setState(() {
                    _selectedIndex = i;
                    AppSnackBar.showCustom(context, message: "You’re browsing Home");
                  });
                }),
              _NavItem(
                index: 1,
                selectedIndex: _selectedIndex,
                defaultIcon: 'assets/icon/video_empty.png',
                activeIcon: 'assets/icon/video.png',
                iconColor: iconColor,
                onTap: (i) {
                  setState(() {
                    _selectedIndex = i;
                    AppSnackBar.showCustom(context, message: "You’re browsing Reels");
                  });
                },
              ),
              _NavItem(
                index: 2,
                selectedIndex: _selectedIndex,
                defaultIcon: 'assets/icon/send.png',
                activeIcon: 'assets/icon/send_filled.png',
                iconColor: iconColor,
                onTap: (i){
                  setState(() {
                    _selectedIndex = i;
                    AppSnackBar.showCustom(context, message: "You’re browsing Send");
                  });
                },
              ),
              _NavItem(
                index: 3,
                selectedIndex: _selectedIndex,
                defaultIcon: 'assets/icon/search.png',
                activeIcon: 'assets/icon/search_filled.png',
                iconColor: iconColor,
                onTap: (i) {
                  setState(() {
                    _selectedIndex = i;
                    AppSnackBar.showCustom(context, message: "You’re browsing Search");
                  });
                },
              ),
              _ProfileNavItem(
                index: 4,
                selectedIndex: _selectedIndex,
                profileImagePath: 'assets/icon/people.png',
                profileBorderColor: profileBorderColor,
                onTap: (i){
                  setState(() {
                    _selectedIndex = i;
                    AppSnackBar.showCustom(context, message: "You’re browsing Account");
                  });
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final int index;
  final int selectedIndex;
  final String defaultIcon;
  final String activeIcon;
  final Color iconColor;
  final ValueChanged<int> onTap;

  const _NavItem({
    required this.index,
    required this.selectedIndex,
    required this.defaultIcon,
    required this.activeIcon,
    required this.iconColor,
    required this.onTap,
  });

  bool get _isSelected => index == selectedIndex;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onTap(index),
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: 50,
        height: 50,
        child: Center(
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 150),
            transitionBuilder: (child, animation) =>
                ScaleTransition(scale: animation, child: child),
            child: Image.asset(
              _isSelected ? activeIcon : defaultIcon,
              key: ValueKey(_isSelected),
              width: 26,
              height: 26,
              color: iconColor,
            ),
          ),
        ),
      ),
    );
  }
}

class _ProfileNavItem extends StatelessWidget {
  final int index;
  final int selectedIndex;
  final String profileImagePath;
  final Color profileBorderColor;
  final ValueChanged<int> onTap;

  const _ProfileNavItem({
    required this.index,
    required this.selectedIndex,
    required this.profileImagePath,
    required this.profileBorderColor,
    required this.onTap,
  });

  bool get _isSelected => index == selectedIndex;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onTap(index),
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: 50,
        height: 50,
        child: Center(
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            width: 27,
            height: 27,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: _isSelected ? profileBorderColor : Colors.transparent,
                width: 2,
              ),
            ),
            child: ClipOval(
              child: Image.asset(
                profileImagePath,
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),
      ),
    );
  }
}