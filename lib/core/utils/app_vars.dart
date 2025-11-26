
class AppVars {
  AppVars._();

  static String? fcmToken = "";
  static String? userToken = "";
  static String bearerToken = "Bearer $userToken";

  static bool isLoggedIn = false;
}
