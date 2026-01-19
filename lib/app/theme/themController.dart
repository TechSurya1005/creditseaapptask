import 'package:creaditsea/app/constants/AppKeys.dart';
import 'package:creaditsea/core/prefs/PrefsHelper.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

class ThemeController extends GetxController {
  bool _isDark = false;

  bool get isDark => _isDark;

  ThemeController() {
    _loadTheme();
  }

  Future<void> _loadTheme() async {
    _isDark = await PrefsHelper.getBool(AppKeys.appTheme) ?? false;
    update();
  }

  Future<void> toggleTheme() async {
    _isDark = !_isDark;
    await PrefsHelper.setBool(AppKeys.appTheme, _isDark);
    update();
  }
}
