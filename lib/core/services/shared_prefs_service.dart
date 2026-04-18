import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefsService {
  static late SharedPreferences _prefs;
  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  static Future<void> setOnBoardingSeen() async {
    await _prefs.setBool('onBoardingSeen', true);
  }

  static bool getOnBoardingSeen() {
    return _prefs.getBool('onBoardingSeen') ?? false;
  }

  static Future<void> saveUserData({required String value}) async {
    await _prefs.setString('save-user', value);
  }

  static String getUserData() {
    return _prefs.getString('save-user') ?? '';
  }
}
