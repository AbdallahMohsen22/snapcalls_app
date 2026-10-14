import 'dart:io';
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:snapcalls_app/core/constants/api_constants.dart';
import 'package:snapcalls_app/features/auth/data/models/update_fcm_token_request_body.dart';
import 'package:snapcalls_app/features/auth/data/models/update_fcm_token_response_model.dart';
import 'package:snapcalls_app/features/auth/data/models/update_voip_token_request_body.dart';
import 'package:snapcalls_app/features/auth/login/data/models/login_request_body.dart';
import 'package:snapcalls_app/features/auth/login/data/models/login_response_model.dart';
import 'package:snapcalls_app/features/auth/register/data/models/register_response_model.dart';
import 'package:snapcalls_app/features/calls/data/models/call_history_response_model.dart';
import 'package:snapcalls_app/features/calls/data/models/call_session_response_model.dart';
import 'package:snapcalls_app/features/calls/data/models/start_call_session_request_body.dart';
import 'package:snapcalls_app/features/contacts/data/models/add_category_request_body.dart';
import 'package:snapcalls_app/features/contacts/data/models/add_category_response_model.dart';
import 'package:snapcalls_app/features/contacts/data/models/add_contact_response_model.dart';
import 'package:snapcalls_app/features/contacts/data/models/contact_categories_response_model.dart';
import 'package:snapcalls_app/features/contacts/data/models/get_all_contacts_response_model.dart';
import 'package:snapcalls_app/features/groups/data/models/add_group_member_request_body.dart';
import 'package:snapcalls_app/features/groups/data/models/add_group_request_body.dart';
import 'package:snapcalls_app/features/groups/data/models/add_group_response_model.dart';
import 'package:snapcalls_app/features/groups/data/models/group_member_model.dart';
import 'package:snapcalls_app/features/groups/data/models/group_model.dart';
import 'package:snapcalls_app/features/groups/data/models/group_call_model.dart';
import 'package:snapcalls_app/features/groups/data/models/start_group_call_response_model.dart';
import 'package:snapcalls_app/features/home/data/models/get_all_users_response_model.dart';
import 'package:snapcalls_app/features/notifications/data/models/notifications_response_model.dart';
import 'package:snapcalls_app/features/notifications/data/models/unread_count_response_model.dart';
import 'package:snapcalls_app/features/settings/data/models/about_us_response_model.dart';
import 'package:snapcalls_app/features/scheduled/data/models/add_schedule_call_request_body.dart';
import 'package:snapcalls_app/features/scheduled/data/models/add_schedule_call_response_model.dart';
import 'package:snapcalls_app/features/scheduled/data/models/calendar_response_model.dart';
import 'package:snapcalls_app/features/scheduled/data/models/get_all_scheduled_calls_response_model.dart';
import 'package:snapcalls_app/features/scheduled/data/models/update_scheduled_call_duration_request_body.dart';
import 'package:snapcalls_app/features/settings/data/models/contact_us_request_body.dart';
import 'package:snapcalls_app/features/settings/data/models/contact_us_response_model.dart';
import 'package:snapcalls_app/features/settings/data/models/privacy_policy_response_model.dart';
import 'package:snapcalls_app/features/settings/data/models/technical_support_response_model.dart';
import 'package:snapcalls_app/features/settings/data/models/terms_and_conditions_response_model.dart';
import 'package:snapcalls_app/features/subscriptions/data/models/plan_model.dart';
import 'package:snapcalls_app/features/subscriptions/data/models/subscribe_request_body.dart';
import 'package:snapcalls_app/features/subscriptions/data/models/subscribe_response_model.dart';
import 'package:snapcalls_app/features/settings/data/models/update_profile_response_model.dart';
import 'package:snapcalls_app/features/subscriptions/data/models/subscription_model.dart';
import 'package:snapcalls_app/features/chat/data/models/chat_response_model.dart';
import 'package:snapcalls_app/features/safety/data/models/report_request_body.dart';
import 'package:snapcalls_app/features/chat/data/models/messages_response_model.dart';
import 'package:snapcalls_app/features/chat/data/models/send_message_response_model.dart';
import 'package:snapcalls_app/features/chat/data/models/create_chat_request_body.dart';
import 'package:snapcalls_app/features/chat/data/models/send_message_request_body.dart';

part 'api_client.g.dart';

@RestApi(baseUrl: ApiConstants.apiBaseUrl)
abstract class ApiClient {
  factory ApiClient(Dio dio, {String baseUrl}) = _ApiClient;

  /// Auth
  @POST(ApiConstants.loginEndPoint)
  Future<LoginResponseModel> login(@Body() LoginRequestBody loginRequestBody);

  @POST(ApiConstants.registerEndPoint)
  Future<RegisterResponseModel> register(@Body() FormData formData);

  @POST(ApiConstants.updateFcmTokenEndPoint)
  Future<UpdateFCMTokenResponseModel> updateFcmToken(
    @Body() UpdateFCMTokenRequestBody updateFCMTokenRequestBody,
  );

  // Placeholder endpoint - see ApiConstants.updateVoipTokenEndPoint.
  @POST(ApiConstants.updateVoipTokenEndPoint)
  Future<void> updateVoipToken(
    @Body() UpdateVoipTokenRequestBody updateVoipTokenRequestBody,
  );

  /// Safety & account (App Store Guidelines 1.2 and 5.1.1(v))
  @DELETE(ApiConstants.deleteAccountEndPoint)
  Future<void> deleteAccount();

  @POST(ApiConstants.reportsEndPoint)
  Future<void> report(@Body() ReportRequestBody reportRequestBody);

  @POST("users/{id}/block")
  Future<void> blockUser(@Path("id") int userId);

  @DELETE("users/{id}/block")
  Future<void> unblockUser(@Path("id") int userId);

  @GET(ApiConstants.blockedUsersEndPoint)
  Future<dynamic> getBlockedUsers();

  /// Contact Categories
  @GET(ApiConstants.contactCategoriesEndPoint)
  Future<ContactCategoriesResponseModel> getContactCategories();

  @POST(ApiConstants.contactCategoriesEndPoint)
  Future<AddCategoryResponseModel> addCategories(
    @Body() AddCategoryRequestBody addCategoryRequestBody,
  );

  @GET(ApiConstants.getAllUsersEndPoint)
  Future<GetAllUsersResponseModel> getAllUsers();

  ///Contacts

  @GET(ApiConstants.getAllContactsEndPoint)
  Future<GetAllContactsResponseModel> getAllContacts(@Query("page") int page);

  @POST(ApiConstants.addContactEndPoint)
  Future<AddContactResponseModel> addContact(@Body() FormData formData);

  ///Get All Scheduled Calls
  @GET(ApiConstants.getAllScheduledCallsEndPoint)
  Future<ScheduledCallsResponseWrapper> getAllScheduledCalls(
    @Query("page") int page,
  );

  @POST(ApiConstants.addScheduledCallsEndPoint)
  Future<AddScheduleCallResponseModel> addScheduledCalls(
    @Body() AddScheduleCallRequestBody addScheduleCallRequestBody,
  );

  @GET("scheduled-calls/{id}")
  Future<ScheduledCallModel> getScheduledCallDetails(@Path("id") int id);

  @POST("scheduled-calls/{id}/accept")
  Future<AddScheduleCallResponseModel> acceptScheduledCall(@Path("id") int id);

  @POST("scheduled-calls/{id}/reject")
  Future<AddScheduleCallResponseModel> rejectScheduledCall(@Path("id") int id);

  @POST("scheduled-calls/{id}/update-duration")
  Future<AddScheduleCallResponseModel> updateScheduledCallDuration(
    @Path("id") int id,
    @Body() UpdateScheduledCallDurationRequestBody requestBody,
  );

  @POST("scheduled-calls/{id}/cancel")
  Future<AddScheduleCallResponseModel> cancelScheduledCall(@Path("id") int id);

  @GET(ApiConstants.scheduledCallsCalendarEndPoint)
  Future<CalendarResponseModel> getScheduledCallsCalendar();

  /// Contact Categories
  @PUT("contact-categories/{id}")
  Future<AddCategoryResponseModel> updateCategory(
    @Path("id") int id,
    @Query("name") String name,
  );

  @DELETE("contact-categories/{id}")
  Future<void> deleteCategory(@Path("id") int id);

  /// Contacts
  @POST("contacts/{id}")
  @MultiPart()
  Future<AddContactResponseModel> updateContact(
    @Path("id") int id,
    @Body() FormData formData,
  );

  @GET("contacts/{id}")
  Future<ContactModel> getContact(@Path("id") int id);

  @DELETE("contacts/{id}")
  Future<void> deleteContact(@Path("id") int id);

  /// Auth
  @POST(ApiConstants.logoutEndPoint)
  Future<void> logout();

  /// Call Sessions
  @POST(ApiConstants.startCallSessionEndPoint)
  Future<CallSessionResponseModel> startCallSession(
    @Body() StartCallSessionRequestBody requestBody,
  );

  @POST("call/{id}/end")
  Future<CallSessionResponseModel> endCallSession(@Path("id") int id);

  @POST("call/{id}/answer")
  Future<CallSessionResponseModel> answerCallSession(@Path("id") int id);

  @GET(ApiConstants.callHistoryEndPoint)
  Future<CallHistoryResponseModel> getCallHistory();

  @GET("call/{id}")
  Future<CallSessionResponseModel> getCallDetails(@Path("id") int id);

  /// Groups
  @GET(ApiConstants.getAllGroupsEndPoint)
  Future<List<GroupModel>> getAllGroups();

  @POST(ApiConstants.addGroupEndPoint)
  Future<AddGroupResponseModel> addGroup(
    @Body() AddGroupRequestBody requestBody,
  );

  @GET("groups/{id}")
  Future<GroupModel> getGroup(@Path("id") int id);

  @DELETE("groups/{id}")
  Future<void> deleteGroup(@Path("id") int id);

  @POST("groups/{id}/members")
  Future<GroupMemberModel> addGroupMember(
    @Path("id") int id,
    @Body() AddGroupMemberRequestBody requestBody,
  );

  @DELETE("groups/{groupId}/members/{userId}")
  Future<void> removeGroupMember(
    @Path("groupId") int groupId,
    @Path("userId") int userId,
  );

  @POST("groups/{id}/call/start")
  Future<StartGroupCallResponseModel> startGroupCall(@Path("id") int id);

  @POST("groups/call/{id}/end")
  Future<GroupCallModel> endGroupCall(@Path("id") int id);

  @GET(ApiConstants.getAllGroupCallsEndPoint)
  Future<CallHistoryResponseModel> getAllGroupCalls();

  /// Subscriptions
  @GET(ApiConstants.getAllPlansEndPoint)
  Future<List<PlanModel>> getAllPlans();

  @GET("plans/{id}")
  Future<PlanModel> getPlan(@Path("id") int id);

  @POST(ApiConstants.subscribeEndPoint)
  Future<SubscribeResponseModel> subscribe(
    @Body() SubscribeRequestBody requestBody,
  );

  @GET(ApiConstants.myPlanEndPoint)
  Future<SubscriptionModel> getMyPlan();

  /// Notifications
  @GET(ApiConstants.getAllNotificationsEndPoint)
  Future<NotificationsResponseModel> getAllNotifications(
    @Query("page") int page,
  );

  @GET(ApiConstants.getUnreadCountNotificationEndPoint)
  Future<UnreadCountResponseModel> getUnreadNotificationCount();

  @POST(ApiConstants.markNotificationAsReadEndPoint)
  Future<void> markNotificationAsRead(@Path("id") int id);

  @POST(ApiConstants.markAllNotificationAsReadEndPoint)
  Future<void> markAllNotificationsAsRead();

  /// Pages
  @GET(ApiConstants.aboutUsEndPoint)
  Future<AboutUsResponseModel> aboutUs();

  @GET(ApiConstants.technicalSupportEndPoint)
  Future<TechnicalSupportResponseModel> getTechnicalSupport();

  @GET(ApiConstants.termsConditionsEndPoint)
  Future<TermsAndConditionsResponseModel> getTermsAndConditions();

  @GET(ApiConstants.privacyPolicyEndPoint)
  Future<PrivacyPolicyResponseModel> getPrivacyPolicy();

  @POST(ApiConstants.contactUsEndPoint)
  Future<ContactUsResponseModel> contactUs(
    @Body() ContactUsRequestBody requestBody,
  );

  @POST(ApiConstants.updateProfileEndPoint)
  Future<UpdateProfileResponseModel> updateProfile(@Body() FormData formData);

  /// Chat
  @POST(ApiConstants.chatsEndPoint)
  Future<ChatResponseModel> createChat(
    @Body() CreateChatRequestBody requestBody,
  );

  @GET("chats/{chatId}/messages")
  Future<MessagesResponseModel> getChatMessages(
    @Path("chatId") int chatId,
    @Query("page") int page,
  );

  @POST("chats/{chatId}/send-message")
  Future<SendMessageResponseModel> sendMessage(
    @Path("chatId") int chatId,
    @Body() SendMessageRequestBody requestBody,
  );

  @POST("chats/{chatId}/send-message")
  @MultiPart()
  Future<SendMessageResponseModel> sendFileMessage(
    @Path("chatId") int chatId,
    @Part(name: "file") File file,
    @Part(name: "type") String type, // "image" or "file"
  );
}
