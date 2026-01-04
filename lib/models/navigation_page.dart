import 'package:flutter/material.dart';

enum AppBarType {
  standard,
  withSearchBar,
  withSearchIcon,
}

class NavigationPage {
  final String titre;
  final IconData icon;
  final IconData iconActive;
  final int? badge;
  final AppBarType appBarType;

  NavigationPage({
    required this.titre, 
    required this.icon, 
    required this.iconActive, 
    this.badge, 
    this.appBarType = AppBarType.standard,
  });
}