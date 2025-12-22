class ApiConstants {
  ApiConstants._();

  // API headers
  static const String applicationJson = "application/json";
  static const apiTimeOut = 60000;

  // API endpoints
  static const apiBaseUrl = "https://snapcall.coddiv.com/api/";
  static const imageUrl = "https://snapcall.coddiv.com/uploads/";

  /// Authentication
  static const registerEndPoint = "register";
  static const loginEndPoint = "login";
  static const updateFcmTokenEndPoint = "save-fcm";
  static const logoutEndPoint = "logout";
  static const getAllUsersEndPoint = "allUsers";


  /// Contact Categories
  static const contactCategoriesEndPoint = "contact-categories";
  static const updateCategoryEndPoint = "contact-categories/3?name=ahmed";
  static const deleteCategoryEndPoint = "contact-categories/3";

  ///Contacts
  static const getAllContactsEndPoint = "contacts";
  static const addContactEndPoint = "contacts";

  ///Scheduled Calls
  static const getAllScheduledCallsEndPoint = "scheduled-calls";
  static const addScheduledCallsEndPoint = "scheduled-calls";
}
