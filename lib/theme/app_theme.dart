import 'package:flutter/material.dart';
import 'package:whatsapp_like/theme/app_color.dart';

ThemeData whatsappDarkTheme = ThemeData.dark().copyWith(
  scaffoldBackgroundColor: WhatsAppDarkColors.background,

  // AppBar Theme
  appBarTheme: const AppBarTheme(
    backgroundColor: WhatsAppDarkColors.background,
    elevation: 0,
    foregroundColor: WhatsAppDarkColors.textPrimary,
  ),

  // Color Scheme
  colorScheme: const ColorScheme.dark(
    primary: WhatsAppDarkColors.accent,
    background: WhatsAppDarkColors.background,
    surface: WhatsAppDarkColors.surface,
    onPrimary: Colors.black,
    onBackground: WhatsAppDarkColors.textPrimary,
    onSurface: WhatsAppDarkColors.textPrimary,
  ),

  // Bottom Navigation Bar Theme
  bottomNavigationBarTheme: const BottomNavigationBarThemeData(
    backgroundColor: WhatsAppDarkColors.background,
    selectedItemColor: WhatsAppDarkColors.accent,
    unselectedItemColor: WhatsAppDarkColors.textSecondary,
  ),

  // Divider Theme
  dividerColor: WhatsAppDarkColors.divider,

  // Text Theme
  textTheme: const TextTheme(
    bodyLarge: TextStyle(color: WhatsAppDarkColors.textPrimary),
    bodyMedium: TextStyle(color: WhatsAppDarkColors.textPrimary),
    bodySmall: TextStyle(color: WhatsAppDarkColors.textSecondary),
  ),

  // Floating Action Button Theme
  floatingActionButtonTheme: const FloatingActionButtonThemeData(
    backgroundColor: WhatsAppDarkColors.accent,
    foregroundColor: Colors.black,
    elevation: 4,
  ),
);
