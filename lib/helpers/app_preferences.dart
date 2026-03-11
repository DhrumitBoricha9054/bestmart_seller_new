import 'package:shared_preferences/shared_preferences.dart';

class AppPreference {
  final String deviceTokenKey = "deviceToken";


  /* STORE DEVICE TOKEN */

  void setDeviceToken(String deviceToken) async {
    final SharedPreferences sharedPreferences =
        await SharedPreferences.getInstance();
    bool isStored = await sharedPreferences.setString(deviceTokenKey, deviceToken);
    if (isStored) {
      print("DEVICE TOKEN STORED...");
    }
  }

  Future<String?> getDeviceToken() async {
    final SharedPreferences sharedPreferences =
        await SharedPreferences.getInstance();
    String? value = await sharedPreferences.getString(deviceTokenKey);
    return value;
  }
}
