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
  // NOTE: placeholder endpoint name, following the "save-fcm" naming
  // convention - the backend does not implement this yet. Needed to send
  // an iOS PushKit VoIP token so killed-app calling can work on iOS (see
  // VoipTokenService / CallKitService). Confirm the real endpoint name
  // with the backend team before relying on this.
  static const updateVoipTokenEndPoint = "save-voip-token";
  static const logoutEndPoint = "logout";

  /// Safety & account (App Store Guidelines 1.2 and 5.1.1(v))
  static const deleteAccountEndPoint = "account";
  static const reportsEndPoint = "reports";
  static const blockedUsersEndPoint = "blocked-users";
  static const getAllUsersEndPoint = "allUsers";
  static const updateProfileEndPoint = "profile";

  /// Contact Categories
  static const contactCategoriesEndPoint = "contact-categories";
  static String updateCategoryEndPoint(int id) => "contact-categories/$id";
  static String deleteCategoryEndPoint(int id) => "contact-categories/$id";

  ///Contacts
  static const getAllContactsEndPoint = "contacts";
  static const addContactEndPoint = "contacts";
  static String updateContactEndPoint(int id) => "contacts/$id";
  static String getContactEndPoint(int id) => "contacts/$id";
  static String deleteContactEndPoint(int id) => "contacts/$id";

  ///Scheduled Calls
  static const getAllScheduledCallsEndPoint = "scheduled-calls";
  static const addScheduledCallsEndPoint = "scheduled-calls";
  static String getScheduledCallEndPoint(int id) => "scheduled-calls/$id";
  static String acceptScheduledCallEndPoint(int id) =>
      "scheduled-calls/$id/accept";
  static String rejectScheduledCallEndPoint(int id) =>
      "scheduled-calls/$id/reject";
  static String updateScheduledCallDurationEndPoint(int id) =>
      "scheduled-calls/$id/update-duration";
  static String cancelScheduledCallEndPoint(int id) =>
      "scheduled-calls/$id/cancel";
  static const scheduledCallsCalendarEndPoint = "scheduled-calls/calendar";

  ///Call Sessions
  static const startCallSessionEndPoint = "call/start";
  static String endCallSessionEndPoint(int id) => "call/$id/end";
  static const callHistoryEndPoint = "call/history";
  static String callDetailsEndPoint(int id) => "call/$id";

  ///Groups
  static const getAllGroupsEndPoint = "groups";
  static const addGroupEndPoint = "groups";
  static String getGroupEndPoint(int id) => "groups/$id";
  static String deleteGroupEndPoint(int id) => "groups/$id";
  static String addGroupMemberEndPoint(int id) => "groups/$id/members";
  static String removeGroupMemberEndPoint(int groupId, int userId) =>
      "groups/$groupId/members/$userId";
  static String startGroupCallEndPoint(int id) => "groups/$id/call/start";
  static String endGroupCallEndPoint(int id) => "groups/call/$id/end";
  static const getAllGroupCallsEndPoint = "groups/calls";

  ///Subscriptions
  static const getAllPlansEndPoint = "plans";
  static String getPlanEndPoint(int id) => "plans/$id";
  static const subscribeEndPoint = "subscribe";
  static const myPlanEndPoint = "my-plan";

  ///Notifications
  static const String getAllNotificationsEndPoint = "notifications";
  static const String getUnreadCountNotificationEndPoint =
      "notifications/unread-count";
  static const String markNotificationAsReadEndPoint =
      "notifications/{id}/read";
  static const String markAllNotificationAsReadEndPoint =
      "notifications/all/read";

  /// Pages
  static const String technicalSupportEndPoint = "settings";
  static const String aboutUsEndPoint = "about-us";
  static const String privacyPolicyEndPoint = "privacy-policy";
  static const String termsConditionsEndPoint = "terms-conditions";
  static const String contactUsEndPoint = "contact-us";

  ///Chat
  static const String chatsEndPoint = "chats";
  static String getMessagesEndPoint(int chatId) => "chats/$chatId/messages";
  static String sendMessageEndPoint(int chatId) => "chats/$chatId/send-message";
}
