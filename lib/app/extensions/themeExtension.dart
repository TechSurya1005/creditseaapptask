import 'package:creaditsea/app/theme/themController.dart';
import 'package:flutter/material.dart';
import 'package:creaditsea/core/di/service_locator.dart';

extension ThemeContext on BuildContext {
  bool get isDarkTheme => sl<ThemeController>().isDark;
}
