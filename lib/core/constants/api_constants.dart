class ApiConstants {
  ApiConstants._();

  // API headers
  static const String applicationJson = "application/json";
  static const apiTimeOut = 60000;

  // API endpoints
  static const apiBaseUrl = "https://snapcall.coddiv.com/api/";
  static const imageUrl = "https://snapcall.coddiv.com/uploads/";
  static const registerEndPoint = "auth/register";
  static const loginEndPoint = "auth/login";
  static const accountVerificationEndPoint = "/auth/account_verification";
  static const resendCodeEndPoint = "/auth/resend-code";
  static const updateFcmTokenEndPoint = "/auth/update_fcm_token";
  static const changePasswordEndPoint = "/auth/change-password";
  static const forgetPasswordEndPoint = "/auth/forget-password";
  static const notificationsEndPoint = "notifications";



  static const contactCategoriesEndPoint = "contact-categories";


}
