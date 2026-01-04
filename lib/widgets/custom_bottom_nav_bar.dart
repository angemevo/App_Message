import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:whatsapp_like/models/navigation_page.dart';
import 'package:whatsapp_like/theme/app_color.dart';
Widget customBottomNavBar({
  required List<NavigationPage> pages,
  required int currentIndex,
  required Function(int) onTap,
  int? notificationCount
}) {
  return Container(
    decoration: BoxDecoration(
      color: WhatsAppDarkColors.background,
      boxShadow: [
        BoxShadow(
          blurRadius: 10,
          color: Colors.black12,
          offset: const Offset(0, -5)
        )
      ],
    ),
    child: BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: onTap,
      type: BottomNavigationBarType.fixed,
      backgroundColor: WhatsAppDarkColors.background,
      selectedItemColor: WhatsAppDarkColors.accent,
      unselectedItemColor: WhatsAppDarkColors.textSecondary,
      showSelectedLabels: true,
      showUnselectedLabels: true,
      items: pages.asMap().entries.map((entry) {
        final index = entry.key;
        final page = entry.value;
        final isSelected = index == currentIndex;

        Widget icon = Icon(isSelected ? page.iconActive : page.icon);

        if (index == 0 && notificationCount != null && notificationCount > 0) {
          icon = Badge(
            label: Text('$notificationCount'),
            child: icon,
          );
        }

        return BottomNavigationBarItem(
          icon: icon,
          label: page.titre
        );
      }).toList(),
    ),
  );
}

