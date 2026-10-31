// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a en locale. All the
// messages from the main program should be duplicated here with the same
// function name.

// Ignore issues from commonly used lints in this file.
// ignore_for_file:unnecessary_brace_in_string_interps, unnecessary_new
// ignore_for_file:prefer_single_quotes,comment_references, directives_ordering
// ignore_for_file:annotate_overrides,prefer_generic_function_type_aliases
// ignore_for_file:unused_import, file_names, avoid_escaping_inner_quotes
// ignore_for_file:unnecessary_string_interpolations, unnecessary_string_escapes

import 'package:intl/intl.dart';
import 'package:intl/message_lookup_by_library.dart';

final messages = new MessageLookup();

typedef String MessageIfAbsent(String messageStr, List<dynamic> args);

class MessageLookup extends MessageLookupByLibrary {
  String get localeName => 'en';

  static String m0(errCode, err) => "Error: ${errCode}, ${err}";

  static String m1(errCode) => "Error ${errCode}";

  static String m2(location) => "${location} away from your location";

  static String m3(name) => "Block ${name}?";

  static String m4(duration) => "Call ended. Duration: ${duration}";

  static String m5(time) => "${time} left";

  static String m6(name) => "Call ${name}";

  static String m7(planName) =>
      "Are you sure you want to subscribe to the plan ${planName}?";

  static String m8(phoneNumber) => "OTP is sent to <a>${phoneNumber}</a>";

  static String m9(errCode) => "Error: ${errCode}";

  static String m10(count) => "Active members: ${count}";

  static String m11(count) => "${count} Members";

  static String m12(name) => "Owner: ${name}";

  static String m13(userName) => "Hello\n<a>${userName}</a>";

  static String m14(name) => "${name} is calling you";

  static String m15(name, link) =>
      "Hi ${name}! I\'m using Snap Calls to chat and call - join me here: ${link}";

  static String m16(phoneNumber) => "OTP is sent to <a>${phoneNumber}</a>";

  static String m17(example) =>
      "Invalid phone number for this country. Example: ${example}";

  static String m18(price) => "${price} <a>/Month</a>";

  static String m19(ratingCount) => "${ratingCount} Rating";

  static String m20(productId) =>
      "check out this ad https://akark.coddiv.com/product/${productId}";

  static String m21(count) =>
      "${Intl.plural(count, zero: 'just now', one: '1 second ago', other: '${count} seconds ago')}";

  static String m22(count) =>
      "${Intl.plural(count, one: '1 day ago', other: '${count} days ago')}";

  static String m23(count) =>
      "${Intl.plural(count, one: '1 hour ago', other: '${count} hours ago')}";

  static String m24(count) =>
      "${Intl.plural(count, one: '1 minute ago', other: '${count} minutes ago')}";

  static String m25(name) => "${name} has been blocked";

  static String m26(name) => "${name} has been unblocked";

  static String m27(description, price, id) =>
      "Hello, I\'m interested in your property *${description}* listed at *${price} IQD*. Could you please provide more details? \nhttps://akark.coddiv.com/product/${id}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "A_fee_of_SAR_will_be_deducted_from_your_card":
        MessageLookupByLibrary.simpleMessage(
          "A fee of SAR 3.67 will be deducted from your card to verify it. The amount will be refunded immediately.",
        ),
    "ErrorHandler_badGateway": MessageLookupByLibrary.simpleMessage(
      "Invalid data, please try again",
    ),
    "ErrorHandler_badRequestError": MessageLookupByLibrary.simpleMessage(
      "bad request. try again later",
    ),
    "ErrorHandler_cacheError": MessageLookupByLibrary.simpleMessage(
      "cache error, try again later",
    ),
    "ErrorHandler_conflictError": MessageLookupByLibrary.simpleMessage(
      "conflict found, try again later",
    ),
    "ErrorHandler_connectionError": MessageLookupByLibrary.simpleMessage(
      "Connection to server failed",
    ),
    "ErrorHandler_connectionTimeout": MessageLookupByLibrary.simpleMessage(
      "Connection timeout with the server",
    ),
    "ErrorHandler_connectionToServerFailed":
        MessageLookupByLibrary.simpleMessage(
          "Connection to the server failed due to internet connection",
        ),
    "ErrorHandler_defaultError": MessageLookupByLibrary.simpleMessage(
      "some thing went wrong, try again later",
    ),
    "ErrorHandler_forbiddenError": MessageLookupByLibrary.simpleMessage(
      "forbidden request. try again later",
    ),
    "ErrorHandler_internalServerError": MessageLookupByLibrary.simpleMessage(
      "some thing went wrong, try again later",
    ),
    "ErrorHandler_methodNotAllowedError": MessageLookupByLibrary.simpleMessage(
      "Unsupported, please try Again later",
    ),
    "ErrorHandler_movedPermanently": MessageLookupByLibrary.simpleMessage(
      "This URL is no longer available",
    ),
    "ErrorHandler_multipleChoices": MessageLookupByLibrary.simpleMessage(
      "Choose an option to continue",
    ),
    "ErrorHandler_noContent": MessageLookupByLibrary.simpleMessage(
      "success with not content",
    ),
    "ErrorHandler_noInternetError": MessageLookupByLibrary.simpleMessage(
      "Please check your internet connection",
    ),
    "ErrorHandler_notFoundError": MessageLookupByLibrary.simpleMessage(
      "url not found, try again later",
    ),
    "ErrorHandler_paymentRequired": MessageLookupByLibrary.simpleMessage(
      "Payment Required",
    ),
    "ErrorHandler_permanentRedirect": MessageLookupByLibrary.simpleMessage(
      "Permanent redirect, method and body will not change",
    ),
    "ErrorHandler_receiveTimeout": MessageLookupByLibrary.simpleMessage(
      "Receive timeout in connection with the server",
    ),
    "ErrorHandler_requestError": MessageLookupByLibrary.simpleMessage(
      "Request to the server was cancelled",
    ),
    "ErrorHandler_sendTimeout": MessageLookupByLibrary.simpleMessage(
      "Send timeout in connection with the server",
    ),
    "ErrorHandler_serviceUnavailable": MessageLookupByLibrary.simpleMessage(
      "Server is under maintenance",
    ),
    "ErrorHandler_somethingWentWrong": MessageLookupByLibrary.simpleMessage(
      "Something went wrong",
    ),
    "ErrorHandler_success": MessageLookupByLibrary.simpleMessage("success"),
    "ErrorHandler_timeoutError": MessageLookupByLibrary.simpleMessage(
      "time out, try again late",
    ),
    "ErrorHandler_tooManyRequests": MessageLookupByLibrary.simpleMessage(
      "Too many requests. Please try again later.",
    ),
    "ErrorHandler_unauthorizedError": MessageLookupByLibrary.simpleMessage(
      "user unauthorized, try again later",
    ),
    "ErrorHandler_unavailableForLegalReasons":
        MessageLookupByLibrary.simpleMessage(
          "Access to this resource is denied due to legal reasons.",
        ),
    "ErrorHandler_unknownError": MessageLookupByLibrary.simpleMessage(
      "some thing went wrong, try again later",
    ),
    "ErrorHandler_unknownErrorOccurred": MessageLookupByLibrary.simpleMessage(
      "Unknown error occurred",
    ),
    "ErrorHandler_unprocessableContentError":
        MessageLookupByLibrary.simpleMessage(
          "unprocessable data, check it and try again",
        ),
    "ErrorWidgets_errorCode": MessageLookupByLibrary.simpleMessage(
      "Error Code",
    ),
    "ErrorWidgets_errorContext": MessageLookupByLibrary.simpleMessage(
      "Error Context",
    ),
    "ErrorWidgets_errorOccurred": MessageLookupByLibrary.simpleMessage(
      "Error Occurred!",
    ),
    "ErrorWidgets_errorSummary": MessageLookupByLibrary.simpleMessage(
      "Error Summary",
    ),
    "ErrorWidgets_exception": MessageLookupByLibrary.simpleMessage("Exception"),
    "GeneralMessages_error": m0,
    "GeneralMessages_noImageAvailable": MessageLookupByLibrary.simpleMessage(
      "No image available",
    ),
    "GeneralMessages_stateError": m1,
    "New": MessageLookupByLibrary.simpleMessage("New"),
    "NoInternetWidget_checkInternetConnection":
        MessageLookupByLibrary.simpleMessage(
          "Something wrong with your connection, Please try again after a moment",
        ),
    "NoInternetWidget_noInternetConnection":
        MessageLookupByLibrary.simpleMessage("No Internet Connection"),
    "aboutUs": MessageLookupByLibrary.simpleMessage("About Us"),
    "about_app": MessageLookupByLibrary.simpleMessage("About the App"),
    "about_app_description": MessageLookupByLibrary.simpleMessage(
      "\"Taskora Provider\" is a comprehensive app that connects you with a wide range of professional home and technical service providers, all with ease and convenience. Whether you need a plumber, an appliance technician, an electronics expert, or any other service, the app offers a flexible and secure way to book the right service at your preferred time. Ragha Provider aims to simplify your daily life with its user-friendly interface, transparent provider ratings, and real-time order status updates.",
    ),
    "accept": MessageLookupByLibrary.simpleMessage("Accept"),
    "accountDeleted": MessageLookupByLibrary.simpleMessage(
      "Your account has been deleted",
    ),
    "account_settings": MessageLookupByLibrary.simpleMessage(
      "Account Settings",
    ),
    "ad": MessageLookupByLibrary.simpleMessage("ad"),
    "adDescription": MessageLookupByLibrary.simpleMessage("Ad Description"),
    "adTitle": MessageLookupByLibrary.simpleMessage("Ad Title"),
    "addAnAd": MessageLookupByLibrary.simpleMessage("Add an ad"),
    "addImages": MessageLookupByLibrary.simpleMessage("Add Image(s)"),
    "addMore": MessageLookupByLibrary.simpleMessage("Add more"),
    "addNewCategory": MessageLookupByLibrary.simpleMessage("Add New Category"),
    "addPhotosOfYourProperty": MessageLookupByLibrary.simpleMessage(
      "Add <a>photos</a> of your property",
    ),
    "addToContacts": MessageLookupByLibrary.simpleMessage(
      "Add to your contacts",
    ),
    "addYourReview": MessageLookupByLibrary.simpleMessage("Add your review"),
    "add_coupon_code": MessageLookupByLibrary.simpleMessage("Add Coupon Code"),
    "address": MessageLookupByLibrary.simpleMessage("Address"),
    "agree_terms": MessageLookupByLibrary.simpleMessage(
      "I agree to the Terms & Conditions",
    ),
    "airConditioning": MessageLookupByLibrary.simpleMessage("Air Conditioning"),
    "alerts": MessageLookupByLibrary.simpleMessage("Alerts"),
    "all": MessageLookupByLibrary.simpleMessage("All"),
    "allScheduledCalls": MessageLookupByLibrary.simpleMessage(
      "All Scheduled Calls",
    ),
    "allUsers": MessageLookupByLibrary.simpleMessage("All Users"),
    "almostDoneContinueFillingOutTheInformation":
        MessageLookupByLibrary.simpleMessage(
          "Almost done. Continue filling out the information",
        ),
    "alreadyHaveAnAccount": MessageLookupByLibrary.simpleMessage(
      "Already have an account,",
    ),
    "amount_reserved": MessageLookupByLibrary.simpleMessage(
      "Amount reserved via Xescrow",
    ),
    "approved": MessageLookupByLibrary.simpleMessage("Approved"),
    "areYouSureYouWantToCloseTheApp": MessageLookupByLibrary.simpleMessage(
      "Are you sure you want to close the app?",
    ),
    "areYouSureYouWantToDeleteYourAccount":
        MessageLookupByLibrary.simpleMessage(
          "Are you sure you want to delete your account?",
        ),
    "are_you_sure_exit": MessageLookupByLibrary.simpleMessage(
      "Are you sure you want to exit?",
    ),
    "attachDocument": MessageLookupByLibrary.simpleMessage("Document"),
    "attachFile": MessageLookupByLibrary.simpleMessage("Attach file"),
    "auction": MessageLookupByLibrary.simpleMessage("Auction"),
    "auctions": MessageLookupByLibrary.simpleMessage("Auctions"),
    "audioType": MessageLookupByLibrary.simpleMessage("Audio"),
    "awayFromYourLocation": m2,
    "back": MessageLookupByLibrary.simpleMessage("Back"),
    "bad": MessageLookupByLibrary.simpleMessage("Bad"),
    "balcony": MessageLookupByLibrary.simpleMessage("Balcony"),
    "balconyTerrace": MessageLookupByLibrary.simpleMessage("Balcony/Terrace"),
    "bank_card_number": MessageLookupByLibrary.simpleMessage(
      "Bank Card Number",
    ),
    "bank_details": MessageLookupByLibrary.simpleMessage("Bank Details"),
    "bathroom": MessageLookupByLibrary.simpleMessage("Bathroom"),
    "bbqArea": MessageLookupByLibrary.simpleMessage("BBQ Area"),
    "beTheFirstToReviewThisProperty": MessageLookupByLibrary.simpleMessage(
      "Be the first to review this property",
    ),
    "bedroom": MessageLookupByLibrary.simpleMessage("Bedroom"),
    "bestConstructionCompanies": MessageLookupByLibrary.simpleMessage(
      "Best Construction Companies",
    ),
    "betterCallManagement": MessageLookupByLibrary.simpleMessage(
      "Better call management, better productivity",
    ),
    "bikeStorage": MessageLookupByLibrary.simpleMessage("Bike Storage"),
    "bio": MessageLookupByLibrary.simpleMessage("Bio"),
    "blockConfirmMessage": MessageLookupByLibrary.simpleMessage(
      "They won\'t be able to call or message you, and you won\'t see them in your lists. You can unblock them anytime in Settings.",
    ),
    "blockConfirmTitle": m3,
    "blockUser": MessageLookupByLibrary.simpleMessage("Block user"),
    "blockedUsers": MessageLookupByLibrary.simpleMessage("Blocked users"),
    "blog": MessageLookupByLibrary.simpleMessage("Blog"),
    "bookmarks": MessageLookupByLibrary.simpleMessage("Favorites"),
    "brief": MessageLookupByLibrary.simpleMessage("Brief"),
    "buy": MessageLookupByLibrary.simpleMessage("Buy"),
    "buyerInformation": MessageLookupByLibrary.simpleMessage(
      "Buyer information",
    ),
    "buyer_information": MessageLookupByLibrary.simpleMessage(
      "Buyer Information",
    ),
    "cableTV": MessageLookupByLibrary.simpleMessage("Cable TV"),
    "cafeteria": MessageLookupByLibrary.simpleMessage("Cafeteria"),
    "call": MessageLookupByLibrary.simpleMessage("Call"),
    "callBalance": MessageLookupByLibrary.simpleMessage("Call Balance"),
    "callDecline": MessageLookupByLibrary.simpleMessage("Decline"),
    "callDetails": MessageLookupByLibrary.simpleMessage("Call Details"),
    "callDuration": MessageLookupByLibrary.simpleMessage("Call Duration"),
    "callEndedWithDuration": m4,
    "callEndsIn30Seconds": MessageLookupByLibrary.simpleMessage(
      "The call will end in 30 seconds",
    ),
    "callErrorMissingId": MessageLookupByLibrary.simpleMessage(
      "Error: call ID not provided",
    ),
    "callInformation": MessageLookupByLibrary.simpleMessage("Call Information"),
    "callNotAnswered": MessageLookupByLibrary.simpleMessage("Not answered"),
    "callNotificationRationale": MessageLookupByLibrary.simpleMessage(
      "SnapCalls needs notifications to ring and show incoming calls when the app is closed.",
    ),
    "callNow": MessageLookupByLibrary.simpleMessage("Call Now"),
    "callNowOnWhatsapp": MessageLookupByLibrary.simpleMessage(
      "Call now on Whatsapp",
    ),
    "callReasonHint": MessageLookupByLibrary.simpleMessage(
      "e.g. Review the new offer",
    ),
    "callReasonNotSpecified": MessageLookupByLibrary.simpleMessage(
      "No reason specified",
    ),
    "callReasonOptionalLabel": MessageLookupByLibrary.simpleMessage(
      "Reason for the call (optional)",
    ),
    "callStatusAccepted": MessageLookupByLibrary.simpleMessage("Accepted"),
    "callStatusCancelled": MessageLookupByLibrary.simpleMessage("Cancelled"),
    "callStatusCompleted": MessageLookupByLibrary.simpleMessage("Completed"),
    "callStatusEnded": MessageLookupByLibrary.simpleMessage("Ended"),
    "callStatusPending": MessageLookupByLibrary.simpleMessage("Pending"),
    "callStatusRejected": MessageLookupByLibrary.simpleMessage("Rejected"),
    "callTimeIsUp": MessageLookupByLibrary.simpleMessage("Call time is over"),
    "callTimeLeft": m5,
    "callTypeLabel": MessageLookupByLibrary.simpleMessage("Call Type"),
    "callTypeVideoCall": MessageLookupByLibrary.simpleMessage("Video call"),
    "callTypeVoiceCall": MessageLookupByLibrary.simpleMessage("Voice call"),
    "callWithName": m6,
    "callerLabel": MessageLookupByLibrary.simpleMessage("Caller"),
    "calls": MessageLookupByLibrary.simpleMessage("Calls"),
    "cancel": MessageLookupByLibrary.simpleMessage("Cancel"),
    "cancelCall": MessageLookupByLibrary.simpleMessage("Cancel call"),
    "cannotCallYourself": MessageLookupByLibrary.simpleMessage(
      "You can\'t call yourself.",
    ),
    "carChargingStations": MessageLookupByLibrary.simpleMessage(
      "Car Charging Stations (EV Charging)",
    ),
    "carak": MessageLookupByLibrary.simpleMessage("Carak"),
    "card_number": MessageLookupByLibrary.simpleMessage("Card Number"),
    "categories": MessageLookupByLibrary.simpleMessage("Categories"),
    "categoryName": MessageLookupByLibrary.simpleMessage("Category Name"),
    "categoryNameHint": MessageLookupByLibrary.simpleMessage(
      "e.g. Work, Family...",
    ),
    "changePassRequestSuccess": MessageLookupByLibrary.simpleMessage(
      "Your password changing request was sent to the admins, they will contact you soon",
    ),
    "changePassword": MessageLookupByLibrary.simpleMessage("Change Password"),
    "changeStatus": MessageLookupByLibrary.simpleMessage("Change Status"),
    "change_language": MessageLookupByLibrary.simpleMessage("Change Language"),
    "changedMyMind": MessageLookupByLibrary.simpleMessage("Changed my mind"),
    "chat": MessageLookupByLibrary.simpleMessage("Chat"),
    "chatQuickReplies": MessageLookupByLibrary.simpleMessage("Quick replies"),
    "chatQuickReplyBusy": MessageLookupByLibrary.simpleMessage(
      "I\'m busy right now.",
    ),
    "chatQuickReplyCallSoon": MessageLookupByLibrary.simpleMessage(
      "I\'ll call you shortly.",
    ),
    "chatQuickReplySchedule": MessageLookupByLibrary.simpleMessage(
      "Let\'s schedule a time.",
    ),
    "chats": MessageLookupByLibrary.simpleMessage("Chats"),
    "checkConnectionAndRetry": MessageLookupByLibrary.simpleMessage(
      "Check your internet connection and try again.",
    ),
    "checkOutThisAd": MessageLookupByLibrary.simpleMessage("Check out this ad"),
    "checkPrivacy": MessageLookupByLibrary.simpleMessage(
      "By creating an account, you agree to our Terms of Use and Privacy Policy",
    ),
    "chooseSection": MessageLookupByLibrary.simpleMessage("Choose Section"),
    "clearSearch": MessageLookupByLibrary.simpleMessage("Clear search"),
    "clubhouse": MessageLookupByLibrary.simpleMessage("Clubhouse"),
    "codeResend": MessageLookupByLibrary.simpleMessage(
      "Code Resend Successfully",
    ),
    "codeResendError": MessageLookupByLibrary.simpleMessage(
      "Code Resend Error",
    ),
    "come_back": MessageLookupByLibrary.simpleMessage("Come back"),
    "comment": MessageLookupByLibrary.simpleMessage("Comment"),
    "common_cancel": MessageLookupByLibrary.simpleMessage("Cancel"),
    "common_confirm": MessageLookupByLibrary.simpleMessage("Confirm"),
    "common_error": MessageLookupByLibrary.simpleMessage("Error"),
    "common_next": MessageLookupByLibrary.simpleMessage("Next"),
    "common_no": MessageLookupByLibrary.simpleMessage("No"),
    "common_ok": MessageLookupByLibrary.simpleMessage("OK"),
    "common_somethingWentWrong": MessageLookupByLibrary.simpleMessage(
      "Something went wrong. Please restart the app.",
    ),
    "common_success": MessageLookupByLibrary.simpleMessage("Success"),
    "common_yes": MessageLookupByLibrary.simpleMessage("Yes"),
    "communityGarden": MessageLookupByLibrary.simpleMessage("Community Garden"),
    "compareBetweenItems": MessageLookupByLibrary.simpleMessage(
      "compare between items",
    ),
    "complete_booking": MessageLookupByLibrary.simpleMessage(
      "Complete Booking",
    ),
    "conciergeService": MessageLookupByLibrary.simpleMessage(
      "Concierge Service",
    ),
    "conferenceRooms": MessageLookupByLibrary.simpleMessage("Conference Rooms"),
    "confirm": MessageLookupByLibrary.simpleMessage("Confirm"),
    "confirmPassword": MessageLookupByLibrary.simpleMessage("Confirm Password"),
    "confirmSubscription": MessageLookupByLibrary.simpleMessage(
      "Confirm subscription",
    ),
    "confirmSubscriptionMessage": m7,
    "confirm_order": MessageLookupByLibrary.simpleMessage("Confirm Order"),
    "confirm_password": MessageLookupByLibrary.simpleMessage(
      "Confirm New Password",
    ),
    "connecting": MessageLookupByLibrary.simpleMessage("Connecting..."),
    "constructionCompanies": MessageLookupByLibrary.simpleMessage(
      "Construction Companies",
    ),
    "contactAddedSuccessfully": MessageLookupByLibrary.simpleMessage(
      "Contact added successfully",
    ),
    "contactDetailsTitle": MessageLookupByLibrary.simpleMessage(
      "Contact Details",
    ),
    "contactInformation": MessageLookupByLibrary.simpleMessage(
      "Contact Information",
    ),
    "contactNotRegisteredMessage": MessageLookupByLibrary.simpleMessage(
      "Invite them to download the app and sign up so you can chat and call each other.",
    ),
    "contactNotRegisteredTitle": MessageLookupByLibrary.simpleMessage(
      "Hasn\'t joined Snap Calls yet",
    ),
    "contactStatusCheckFailed": MessageLookupByLibrary.simpleMessage(
      "Couldn\'t check if this contact has joined yet.",
    ),
    "contactUs": MessageLookupByLibrary.simpleMessage("Contact us"),
    "continueAsAGuest": MessageLookupByLibrary.simpleMessage(
      "Continue as a guest",
    ),
    "continueBtn": MessageLookupByLibrary.simpleMessage("Continue"),
    "couldNotLoadImage": MessageLookupByLibrary.simpleMessage(
      "Couldn\'t load image",
    ),
    "coupon_code": MessageLookupByLibrary.simpleMessage("Add Coupon Code"),
    "createAd": MessageLookupByLibrary.simpleMessage("Create Ad"),
    "createAdFormIndividuals": MessageLookupByLibrary.simpleMessage(
      "Create Ad Form (Individuals)",
    ),
    "createNewAccount": MessageLookupByLibrary.simpleMessage(
      "Create new account",
    ),
    "create_account": MessageLookupByLibrary.simpleMessage(
      "Create New Account",
    ),
    "current_orders": MessageLookupByLibrary.simpleMessage("Current Orders"),
    "customDuration": MessageLookupByLibrary.simpleMessage("Custom"),
    "cvv": MessageLookupByLibrary.simpleMessage("CVV"),
    "cvv_code": MessageLookupByLibrary.simpleMessage("CVV Code"),
    "data_review": MessageLookupByLibrary.simpleMessage("Data Review"),
    "date": MessageLookupByLibrary.simpleMessage("Date"),
    "dateToday": MessageLookupByLibrary.simpleMessage("Today"),
    "dateTomorrow": MessageLookupByLibrary.simpleMessage("Tomorrow"),
    "dateYesterday": MessageLookupByLibrary.simpleMessage("Yesterday"),
    "days": MessageLookupByLibrary.simpleMessage("Days"),
    "defaultUserName": MessageLookupByLibrary.simpleMessage("User"),
    "deleteAccount": MessageLookupByLibrary.simpleMessage("Delete Account"),
    "deleteAccountConfirm": MessageLookupByLibrary.simpleMessage(
      "Delete permanently",
    ),
    "deleteAccountMessage": MessageLookupByLibrary.simpleMessage(
      "This permanently deletes your account, profile, contacts, chats and call history. This can\'t be undone.",
    ),
    "deleteAccountTitle": MessageLookupByLibrary.simpleMessage(
      "Delete your account?",
    ),
    "deleteAd": MessageLookupByLibrary.simpleMessage("Delete Ad"),
    "demoAccountA": MessageLookupByLibrary.simpleMessage(
      "Reviewer A (+46700000001)",
    ),
    "demoAccountB": MessageLookupByLibrary.simpleMessage(
      "Reviewer B (+46700000002)",
    ),
    "demoAccountSubtitle": MessageLookupByLibrary.simpleMessage(
      "Tap to autofill demo credentials for instant testing",
    ),
    "demoAccountsTitle": MessageLookupByLibrary.simpleMessage(
      "Demo Accounts (App Store Review)",
    ),
    "didntReceiveTheVerificationCoderesendTheVerificationCode":
        MessageLookupByLibrary.simpleMessage(
          "Didn\'t receive the verification code? <a>Resend the verification code</a>",
        ),
    "displayAd": MessageLookupByLibrary.simpleMessage("Display Ad"),
    "doNotLetTheCostStopYou": MessageLookupByLibrary.simpleMessage(
      "Don\'t let the cost stop you... with Cark, we\'ve fixed it for you",
    ),
    "doNotShowAgain": MessageLookupByLibrary.simpleMessage("Do not show again"),
    "dogPark": MessageLookupByLibrary.simpleMessage("Dog Park"),
    "dontHaveAnAccount": MessageLookupByLibrary.simpleMessage(
      "Don\'t have an account,",
    ),
    "duration": MessageLookupByLibrary.simpleMessage("Duration"),
    "durationShort": MessageLookupByLibrary.simpleMessage("Duration"),
    "electricity": MessageLookupByLibrary.simpleMessage("Electricity"),
    "elevator": MessageLookupByLibrary.simpleMessage("Elevator"),
    "email": MessageLookupByLibrary.simpleMessage("Email"),
    "email_or_phone": MessageLookupByLibrary.simpleMessage(
      "Email or Mobile Number",
    ),
    "emergency_services": MessageLookupByLibrary.simpleMessage(
      "Emergency services",
    ),
    "emojis": MessageLookupByLibrary.simpleMessage("Emojis"),
    "emptyAddMembersMessage": MessageLookupByLibrary.simpleMessage(
      "Everyone available is already in this group.",
    ),
    "emptyAddMembersTitle": MessageLookupByLibrary.simpleMessage(
      "No one left to add",
    ),
    "emptyBlockedMessage": MessageLookupByLibrary.simpleMessage(
      "People you block can\'t call or message you. You can block someone from their profile or chat.",
    ),
    "emptyCallsMessage": MessageLookupByLibrary.simpleMessage(
      "Your call history will appear here. Start a voice or video call from Home.",
    ),
    "emptyCallsTitle": MessageLookupByLibrary.simpleMessage("No calls yet"),
    "emptyCategoryMessage": MessageLookupByLibrary.simpleMessage(
      "Add a contact to this category or pick another one above.",
    ),
    "emptyCategoryTitle": MessageLookupByLibrary.simpleMessage(
      "No contacts in this category",
    ),
    "emptyChatMessage": MessageLookupByLibrary.simpleMessage(
      "Say hello to start the conversation, or schedule a call.",
    ),
    "emptyChatTitle": MessageLookupByLibrary.simpleMessage("No messages yet"),
    "emptyContactsMessage": MessageLookupByLibrary.simpleMessage(
      "Add the people you talk to most and call them with one tap.",
    ),
    "emptyContactsTitle": MessageLookupByLibrary.simpleMessage(
      "Your contacts list is empty",
    ),
    "emptyGroupsAction": MessageLookupByLibrary.simpleMessage("Create a group"),
    "emptyGroupsMessage": MessageLookupByLibrary.simpleMessage(
      "Create a group to call several people at once.",
    ),
    "emptyGroupsTitle": MessageLookupByLibrary.simpleMessage("No groups yet"),
    "emptyNotificationsMessage": MessageLookupByLibrary.simpleMessage(
      "Call reminders, missed calls and updates will show up here.",
    ),
    "emptyNotificationsTitle": MessageLookupByLibrary.simpleMessage(
      "You\'re all caught up",
    ),
    "emptyPlansMessage": MessageLookupByLibrary.simpleMessage(
      "Plans will be available soon. Pull down to refresh.",
    ),
    "emptyProfileCallsMessage": MessageLookupByLibrary.simpleMessage(
      "Use the call buttons above to start a voice or video call.",
    ),
    "emptyProfileCallsTitle": MessageLookupByLibrary.simpleMessage(
      "No calls together yet",
    ),
    "emptyScheduledMessage": MessageLookupByLibrary.simpleMessage(
      "Plan a call ahead: choose a person, pick a time and add a reason. You\'ll both be reminded when it\'s time.",
    ),
    "emptyScheduledTitle": MessageLookupByLibrary.simpleMessage(
      "No scheduled calls yet",
    ),
    "emptySearchMessage": MessageLookupByLibrary.simpleMessage(
      "Try a different name or phone number.",
    ),
    "emptyUsersMessage": MessageLookupByLibrary.simpleMessage(
      "When people join SnapCalls they\'ll appear here, ready for a voice or video call.",
    ),
    "emptyUsersTitle": MessageLookupByLibrary.simpleMessage("No one here yet"),
    "endCallTooltip": MessageLookupByLibrary.simpleMessage("End call"),
    "endTime": MessageLookupByLibrary.simpleMessage("End Time"),
    "end_date": MessageLookupByLibrary.simpleMessage("End Date"),
    "end_time": MessageLookupByLibrary.simpleMessage("End Time"),
    "energyEfficientAppliances": MessageLookupByLibrary.simpleMessage(
      "Energy-Efficient Appliances",
    ),
    "engineeringOffices": MessageLookupByLibrary.simpleMessage(
      "Engineering Offices",
    ),
    "enterBasicDetails": MessageLookupByLibrary.simpleMessage(
      "Enter the area, purpose, type, and details",
    ),
    "enterConfirmationCode": MessageLookupByLibrary.simpleMessage(
      "Enter confirmation code",
    ),
    "enterDurationMinutes": MessageLookupByLibrary.simpleMessage(
      "Enter minutes",
    ),
    "enterNewPassword": MessageLookupByLibrary.simpleMessage(
      "Enter new password",
    ),
    "enterOtpCode": MessageLookupByLibrary.simpleMessage("Enter OTP Code"),
    "enterPriceCorrectly": MessageLookupByLibrary.simpleMessage(
      "Enter the price in the correct format (optional field)",
    ),
    "enterThe4NumbersThatWereSentToYourPhone": m8,
    "enterTheCode": MessageLookupByLibrary.simpleMessage("Enter the code"),
    "enterValidDuration": MessageLookupByLibrary.simpleMessage(
      "Enter a valid duration in minutes.",
    ),
    "environmentFacilities": MessageLookupByLibrary.simpleMessage(
      "Environment/Facilities",
    ),
    "error": MessageLookupByLibrary.simpleMessage("Error"),
    "errorHandler_badGateway": MessageLookupByLibrary.simpleMessage(
      "Invalid data. Please try again.",
    ),
    "errorHandler_badRequest": MessageLookupByLibrary.simpleMessage(
      "Bad request. Try again later.",
    ),
    "errorHandler_cacheError": MessageLookupByLibrary.simpleMessage(
      "Cache error. Try again later.",
    ),
    "errorHandler_conflict": MessageLookupByLibrary.simpleMessage(
      "Conflict found. Try again later.",
    ),
    "errorHandler_connectionError": MessageLookupByLibrary.simpleMessage(
      "Connection to the server failed.",
    ),
    "errorHandler_connectionTimeout": MessageLookupByLibrary.simpleMessage(
      "Connection timeout with the server.",
    ),
    "errorHandler_forbidden": MessageLookupByLibrary.simpleMessage(
      "Forbidden request. Try again later.",
    ),
    "errorHandler_genericError": MessageLookupByLibrary.simpleMessage(
      "Something went wrong. Please try again later.",
    ),
    "errorHandler_internalServerError": MessageLookupByLibrary.simpleMessage(
      "Something went wrong. Please try again later.",
    ),
    "errorHandler_methodNotAllowed": MessageLookupByLibrary.simpleMessage(
      "Unsupported. Please try again later.",
    ),
    "errorHandler_movedPermanently": MessageLookupByLibrary.simpleMessage(
      "This URL is no longer available.",
    ),
    "errorHandler_multipleChoices": MessageLookupByLibrary.simpleMessage(
      "Choose an option to continue.",
    ),
    "errorHandler_noContent": MessageLookupByLibrary.simpleMessage(
      "Success with no content.",
    ),
    "errorHandler_noInternet": MessageLookupByLibrary.simpleMessage(
      "Please check your internet connection.",
    ),
    "errorHandler_notFound": MessageLookupByLibrary.simpleMessage(
      "URL not found. Try again later.",
    ),
    "errorHandler_paymentRequired": MessageLookupByLibrary.simpleMessage(
      "Payment required.",
    ),
    "errorHandler_permanentRedirect": MessageLookupByLibrary.simpleMessage(
      "Permanent redirect. Method and body will not change.",
    ),
    "errorHandler_receiveTimeout": MessageLookupByLibrary.simpleMessage(
      "Receive timeout in connection with the server.",
    ),
    "errorHandler_requestCancelled": MessageLookupByLibrary.simpleMessage(
      "Request to the server was cancelled.",
    ),
    "errorHandler_sendTimeout": MessageLookupByLibrary.simpleMessage(
      "Send timeout in connection with the server.",
    ),
    "errorHandler_serviceUnavailable": MessageLookupByLibrary.simpleMessage(
      "Server is under maintenance.",
    ),
    "errorHandler_somethingWentWrong": MessageLookupByLibrary.simpleMessage(
      "Something went wrong.",
    ),
    "errorHandler_success": MessageLookupByLibrary.simpleMessage("Success"),
    "errorHandler_timeout": MessageLookupByLibrary.simpleMessage(
      "Request timed out. Try again later.",
    ),
    "errorHandler_tooManyRequests": MessageLookupByLibrary.simpleMessage(
      "Too many requests. Please try again later.",
    ),
    "errorHandler_unauthorized": MessageLookupByLibrary.simpleMessage(
      "User unauthorized. Try again later.",
    ),
    "errorHandler_unavailableForLegalReasons":
        MessageLookupByLibrary.simpleMessage(
          "Access denied due to legal reasons.",
        ),
    "errorHandler_unknownError": MessageLookupByLibrary.simpleMessage(
      "An unknown error occurred.",
    ),
    "errorHandler_unprocessableContent": MessageLookupByLibrary.simpleMessage(
      "Unprocessable data. Check and try again.",
    ),
    "errorWidgets_errorCode": MessageLookupByLibrary.simpleMessage(
      "Error Code",
    ),
    "errorWidgets_errorContext": MessageLookupByLibrary.simpleMessage(
      "Error Context",
    ),
    "errorWidgets_errorOccurred": MessageLookupByLibrary.simpleMessage(
      "An error occurred!",
    ),
    "errorWidgets_errorSummary": MessageLookupByLibrary.simpleMessage(
      "Error Summary",
    ),
    "errorWidgets_exception": MessageLookupByLibrary.simpleMessage("Exception"),
    "evaluations": MessageLookupByLibrary.simpleMessage("Evaluations"),
    "eventSpaces": MessageLookupByLibrary.simpleMessage("Event Spaces"),
    "excellent": MessageLookupByLibrary.simpleMessage("Excellent"),
    "expiry_date": MessageLookupByLibrary.simpleMessage("Expiry Date"),
    "facebook": MessageLookupByLibrary.simpleMessage("Facebook"),
    "failedToLoadSections": MessageLookupByLibrary.simpleMessage(
      "Failed to load sections",
    ),
    "failed_to_select_location": MessageLookupByLibrary.simpleMessage(
      "Failed to select location",
    ),
    "fastCall": MessageLookupByLibrary.simpleMessage("Fast call"),
    "featured": MessageLookupByLibrary.simpleMessage("Featured"),
    "featuredAd": MessageLookupByLibrary.simpleMessage("Featured Ad"),
    "feedback": MessageLookupByLibrary.simpleMessage(
      "How was your experience with us?",
    ),
    "fencedYard": MessageLookupByLibrary.simpleMessage("Fenced Yard"),
    "findAHomeApartment": MessageLookupByLibrary.simpleMessage(
      "Find a Home, Apartment",
    ),
    "finish": MessageLookupByLibrary.simpleMessage("Finish"),
    "fireplace": MessageLookupByLibrary.simpleMessage("Fireplace"),
    "firstName": MessageLookupByLibrary.simpleMessage("First Name"),
    "first_step": MessageLookupByLibrary.simpleMessage("First Step"),
    "forgot": MessageLookupByLibrary.simpleMessage("Forgot Password"),
    "forgotPasswordQuestion": MessageLookupByLibrary.simpleMessage(
      "Forgot password?",
    ),
    "forgotPasswordWord": MessageLookupByLibrary.simpleMessage(
      "Forgot password",
    ),
    "forgot_password": MessageLookupByLibrary.simpleMessage("Forgot Password?"),
    "full_name": MessageLookupByLibrary.simpleMessage("Full Name"),
    "fullyFurnished": MessageLookupByLibrary.simpleMessage("Fully Furnished"),
    "gardenYard": MessageLookupByLibrary.simpleMessage("Garden/Yard"),
    "gasSupply": MessageLookupByLibrary.simpleMessage("Gas Supply"),
    "gatedCommunity": MessageLookupByLibrary.simpleMessage("Gated Community"),
    "general_error": m9,
    "good": MessageLookupByLibrary.simpleMessage("Good"),
    "grandTotal": MessageLookupByLibrary.simpleMessage("Grand Total"),
    "grand_total": MessageLookupByLibrary.simpleMessage(
      "Grand Total (VAT included)",
    ),
    "greenBuildingCertification": MessageLookupByLibrary.simpleMessage(
      "Green Building Certification (LEED, ENERGY STAR)",
    ),
    "groupActiveMembers": m10,
    "groupAdd": MessageLookupByLibrary.simpleMessage("Add"),
    "groupAddMember": MessageLookupByLibrary.simpleMessage("Add Member"),
    "groupAddNew": MessageLookupByLibrary.simpleMessage("Add New Group"),
    "groupAddedSuccessfully": MessageLookupByLibrary.simpleMessage(
      "Group added successfully",
    ),
    "groupCallBalance": MessageLookupByLibrary.simpleMessage(
      "Group call balance",
    ),
    "groupCallEnded": MessageLookupByLibrary.simpleMessage("Group call ended"),
    "groupCallStarted": MessageLookupByLibrary.simpleMessage(
      "Group call started",
    ),
    "groupCallTitle": MessageLookupByLibrary.simpleMessage("Group call"),
    "groupDescription": MessageLookupByLibrary.simpleMessage("Description"),
    "groupEndCall": MessageLookupByLibrary.simpleMessage("End"),
    "groupMemberAddedSuccessfully": MessageLookupByLibrary.simpleMessage(
      "Member added successfully",
    ),
    "groupMembersCount": m11,
    "groupName": MessageLookupByLibrary.simpleMessage("Group Name"),
    "groupNameRequired": MessageLookupByLibrary.simpleMessage(
      "Please enter group name",
    ),
    "groupNoGroupsFound": MessageLookupByLibrary.simpleMessage(
      "No groups found",
    ),
    "groupOwner": m12,
    "groupSearchUsersHint": MessageLookupByLibrary.simpleMessage(
      "Search for users...",
    ),
    "groupStartCall": MessageLookupByLibrary.simpleMessage("Start"),
    "groupUnknownOwner": MessageLookupByLibrary.simpleMessage("Unknown"),
    "groupYou": MessageLookupByLibrary.simpleMessage("You"),
    "groups": MessageLookupByLibrary.simpleMessage("Groups"),
    "guestLabel": MessageLookupByLibrary.simpleMessage("Guest"),
    "gymFitnessCenter": MessageLookupByLibrary.simpleMessage(
      "Gym/Fitness Center",
    ),
    "heating": MessageLookupByLibrary.simpleMessage("Heating"),
    "hello": m13,
    "helloFillInTheDetailsOfYourProperty": MessageLookupByLibrary.simpleMessage(
      "Hello, Fill in the details of your <a>property</a>",
    ),
    "highSpeedInternet": MessageLookupByLibrary.simpleMessage(
      "High-Speed Internet",
    ),
    "home": MessageLookupByLibrary.simpleMessage("Home"),
    "homeChooseContact": MessageLookupByLibrary.simpleMessage(
      "Choose who to schedule with",
    ),
    "homeContacts": MessageLookupByLibrary.simpleMessage("Contacts"),
    "homeLoadMore": MessageLookupByLibrary.simpleMessage("Load more"),
    "homeNoContactsYet": MessageLookupByLibrary.simpleMessage(
      "No contacts yet",
    ),
    "homeOffice": MessageLookupByLibrary.simpleMessage("Home Office"),
    "homeShowLess": MessageLookupByLibrary.simpleMessage("Show less"),
    "homeTheater": MessageLookupByLibrary.simpleMessage("Home Theater"),
    "how_was_your_experience_with_us": MessageLookupByLibrary.simpleMessage(
      "How was your experience with us?",
    ),
    "i_agree_on": MessageLookupByLibrary.simpleMessage("I agree on"),
    "ignore": MessageLookupByLibrary.simpleMessage("Ignore"),
    "includePropertyImagesOnly": MessageLookupByLibrary.simpleMessage(
      "Include property-related images only (optional field)",
    ),
    "incomingCallNotificationBody": m14,
    "incomingCallNotificationTitle": MessageLookupByLibrary.simpleMessage(
      "Incoming call",
    ),
    "incomingVideoCall": MessageLookupByLibrary.simpleMessage(
      "Incoming video call",
    ),
    "incomingVoiceCall": MessageLookupByLibrary.simpleMessage(
      "Incoming voice call",
    ),
    "indoorPool": MessageLookupByLibrary.simpleMessage("Indoor Pool"),
    "instagram": MessageLookupByLibrary.simpleMessage("Instagram"),
    "instantAudioCall": MessageLookupByLibrary.simpleMessage(
      "Instant audio call",
    ),
    "instantCallLabel": MessageLookupByLibrary.simpleMessage("Instant call"),
    "instantVideoCall": MessageLookupByLibrary.simpleMessage(
      "Instant video call",
    ),
    "internetWiFi": MessageLookupByLibrary.simpleMessage("Internet/Wi-Fi"),
    "inviteMessage": m15,
    "iqd": MessageLookupByLibrary.simpleMessage("IQD"),
    "join": MessageLookupByLibrary.simpleMessage("Join"),
    "kitchen": MessageLookupByLibrary.simpleMessage("Kitchen"),
    "language": MessageLookupByLibrary.simpleMessage("Language"),
    "lastName": MessageLookupByLibrary.simpleMessage("Last Name"),
    "laundryRoom": MessageLookupByLibrary.simpleMessage("Laundry Room"),
    "leave_your_message": MessageLookupByLibrary.simpleMessage(
      "Leave your message",
    ),
    "legalDivisions": MessageLookupByLibrary.simpleMessage("Legal Divisions"),
    "livingRoom": MessageLookupByLibrary.simpleMessage("Living Room"),
    "loading": MessageLookupByLibrary.simpleMessage("Loading"),
    "locationAndUtilities": MessageLookupByLibrary.simpleMessage(
      "Location and Utilities",
    ),
    "locationPermissionIsDenied": MessageLookupByLibrary.simpleMessage(
      "Location permission is denied.",
    ),
    "locationServiceIsDisabled": MessageLookupByLibrary.simpleMessage(
      "Location service is disabled.",
    ),
    "login": MessageLookupByLibrary.simpleMessage("Login"),
    "logout": MessageLookupByLibrary.simpleMessage("Logout"),
    "maintenance_services": MessageLookupByLibrary.simpleMessage("Maintenance"),
    "markAllAsRead": MessageLookupByLibrary.simpleMessage("Mark all as read"),
    "meeting_delivery": MessageLookupByLibrary.simpleMessage(
      "Meeting takes place between both parties to deliver the product",
    ),
    "mentionAreaSize": MessageLookupByLibrary.simpleMessage(
      "Mention details such as the area/size",
    ),
    "messageSentSuccessfully": MessageLookupByLibrary.simpleMessage(
      "Message sent successfully",
    ),
    "minutesUnit": MessageLookupByLibrary.simpleMessage("min"),
    "missedCallTitle": MessageLookupByLibrary.simpleMessage("Missed call"),
    "modernKitchen": MessageLookupByLibrary.simpleMessage("Modern Kitchen"),
    "month": MessageLookupByLibrary.simpleMessage("Month"),
    "more": MessageLookupByLibrary.simpleMessage("More"),
    "moreOptions": MessageLookupByLibrary.simpleMessage("More options"),
    "muteAudio": MessageLookupByLibrary.simpleMessage("Mute"),
    "myAds": MessageLookupByLibrary.simpleMessage("My Ads"),
    "name": MessageLookupByLibrary.simpleMessage("Name"),
    "newAds": MessageLookupByLibrary.simpleMessage("New Ads"),
    "newNotification": MessageLookupByLibrary.simpleMessage("New notification"),
    "newPassword": MessageLookupByLibrary.simpleMessage("New Password"),
    "newPasswordConfirmation": MessageLookupByLibrary.simpleMessage(
      "New Password Confirmation",
    ),
    "new_password": MessageLookupByLibrary.simpleMessage("Enter New Password"),
    "next": MessageLookupByLibrary.simpleMessage("Next"),
    "no": MessageLookupByLibrary.simpleMessage("No"),
    "noBioAvailable": MessageLookupByLibrary.simpleMessage(
      "No bio available for this user",
    ),
    "noBlockedUsers": MessageLookupByLibrary.simpleMessage(
      "You haven\'t blocked anyone",
    ),
    "noCallsYet": MessageLookupByLibrary.simpleMessage("No calls yet"),
    "noMessagesYetStartConversation": MessageLookupByLibrary.simpleMessage(
      "No messages yet, start the conversation",
    ),
    "noPlansAvailable": MessageLookupByLibrary.simpleMessage(
      "No Plans Available",
    ),
    "noReviews": MessageLookupByLibrary.simpleMessage("No Reviews"),
    "noScheduledCallsYet": MessageLookupByLibrary.simpleMessage(
      "No scheduled calls yet",
    ),
    "noSearchResults": MessageLookupByLibrary.simpleMessage("No results found"),
    "noUnitsFound": MessageLookupByLibrary.simpleMessage("No units found"),
    "noUsersFound": MessageLookupByLibrary.simpleMessage("No users found"),
    "no_account": MessageLookupByLibrary.simpleMessage(
      "I don\'t have an account, create one",
    ),
    "noiseReductionFeatures": MessageLookupByLibrary.simpleMessage(
      "Noise Reduction Features",
    ),
    "normalAd": MessageLookupByLibrary.simpleMessage("Normal Ad"),
    "notAvailable": MessageLookupByLibrary.simpleMessage("Not available"),
    "notes": MessageLookupByLibrary.simpleMessage("Notes"),
    "notificationPermissionTitle": MessageLookupByLibrary.simpleMessage(
      "Allow call notifications",
    ),
    "notifications": MessageLookupByLibrary.simpleMessage("Notifications"),
    "officeAddress": MessageLookupByLibrary.simpleMessage(
      "Real Estate Company address",
    ),
    "officeName": MessageLookupByLibrary.simpleMessage(
      "Real Estate Company name",
    ),
    "oldPassword": MessageLookupByLibrary.simpleMessage("Old Password"),
    "on_site_service": MessageLookupByLibrary.simpleMessage("On-Site Service"),
    "onboardingHeadline": MessageLookupByLibrary.simpleMessage(
      "Every call with a purpose,\nevery minute with value.",
    ),
    "onboardingSubtitle": MessageLookupByLibrary.simpleMessage(
      "Set the reason and length of your call, then start talking with clarity.",
    ),
    "openEndedCall": MessageLookupByLibrary.simpleMessage("Open"),
    "order_accepted": MessageLookupByLibrary.simpleMessage(
      "The order delivery has been accepted",
    ),
    "order_code": MessageLookupByLibrary.simpleMessage("order_code"),
    "order_delivered": MessageLookupByLibrary.simpleMessage(
      "The order has been delivered",
    ),
    "order_details": MessageLookupByLibrary.simpleMessage("Order Details"),
    "order_pending": MessageLookupByLibrary.simpleMessage(
      "The order is being prepared",
    ),
    "order_ready": MessageLookupByLibrary.simpleMessage(
      "Your order is ready for delivery",
    ),
    "orders": MessageLookupByLibrary.simpleMessage("Orders"),
    "others": MessageLookupByLibrary.simpleMessage("Others"),
    "otpIsSendTo": m16,
    "otpMustBe6Digits": MessageLookupByLibrary.simpleMessage(
      "OTP must be 6 digits",
    ),
    "otpResentSuccessfully": MessageLookupByLibrary.simpleMessage(
      "OTP resent successfully",
    ),
    "otp_enter": MessageLookupByLibrary.simpleMessage("Enter OTP Code"),
    "outdoorSeating": MessageLookupByLibrary.simpleMessage("Outdoor Seating"),
    "packages": MessageLookupByLibrary.simpleMessage("Packages"),
    "parking": MessageLookupByLibrary.simpleMessage(
      "Parking (Garage, Driveway, Covered Parking)",
    ),
    "parkingLot": MessageLookupByLibrary.simpleMessage("Parking Lot"),
    "password": MessageLookupByLibrary.simpleMessage("Password"),
    "passwordConfirmation": MessageLookupByLibrary.simpleMessage(
      "Password Confirmation",
    ),
    "passwordMustBeAtLeast8Characters": MessageLookupByLibrary.simpleMessage(
      "Password must be at least 8 characters",
    ),
    "passwordsDoNotMatch": MessageLookupByLibrary.simpleMessage(
      "Passwords do not match",
    ),
    "passwordsDoesNotMatch": MessageLookupByLibrary.simpleMessage(
      "Passwords does not match",
    ),
    "passwordsMatch": MessageLookupByLibrary.simpleMessage("Passwords match"),
    "payment_details": MessageLookupByLibrary.simpleMessage("Payment Details"),
    "payment_method": MessageLookupByLibrary.simpleMessage("Payment Method"),
    "pending": MessageLookupByLibrary.simpleMessage("Pending"),
    "perMonth": MessageLookupByLibrary.simpleMessage("Per Month"),
    "personalAccount": MessageLookupByLibrary.simpleMessage("Personal Account"),
    "personal_details": MessageLookupByLibrary.simpleMessage(
      "Personal Details",
    ),
    "personal_info": MessageLookupByLibrary.simpleMessage(
      "Personal Information",
    ),
    "petFriendlyFeatures": MessageLookupByLibrary.simpleMessage(
      "Pet-Friendly Features",
    ),
    "phone": MessageLookupByLibrary.simpleMessage("Phone"),
    "phoneInvalid": MessageLookupByLibrary.simpleMessage(
      "Please enter a valid phone number",
    ),
    "phoneInvalidExample": m17,
    "phoneNumber": MessageLookupByLibrary.simpleMessage("Phone Number"),
    "phoneNumberAlreadyRegistered": MessageLookupByLibrary.simpleMessage(
      "Phone number already registered",
    ),
    "phoneRequired": MessageLookupByLibrary.simpleMessage(
      "Please enter your phone number",
    ),
    "photoGallery": MessageLookupByLibrary.simpleMessage("Photo Gallery"),
    "pinIsIncorrect": MessageLookupByLibrary.simpleMessage("Pin is incorrect"),
    "pinterest": MessageLookupByLibrary.simpleMessage("Pinterest"),
    "playground": MessageLookupByLibrary.simpleMessage("Playground"),
    "pleaseAcceptTheTermsAndConditions": MessageLookupByLibrary.simpleMessage(
      "Please accept the terms and conditions",
    ),
    "pleaseConfirmYourNewPassword": MessageLookupByLibrary.simpleMessage(
      "Please confirm your new password",
    ),
    "pleaseConfirmYourPassword": MessageLookupByLibrary.simpleMessage(
      "Please confirm your password",
    ),
    "pleaseEnterAValidEmail": MessageLookupByLibrary.simpleMessage(
      "Please enter a valid email",
    ),
    "pleaseEnterAValidPassword": MessageLookupByLibrary.simpleMessage(
      "Please enter a valid password",
    ),
    "pleaseEnterAValidPhoneNumber": MessageLookupByLibrary.simpleMessage(
      "Please enter a valid phone number",
    ),
    "pleaseEnterOtp": MessageLookupByLibrary.simpleMessage("Please enter OTP"),
    "pleaseEnterTheActivationCode": MessageLookupByLibrary.simpleMessage(
      "Please enter the activation code",
    ),
    "pleaseEnterYourConfirmPassword": MessageLookupByLibrary.simpleMessage(
      "Please enter your confirm password",
    ),
    "pleaseEnterYourEmail": MessageLookupByLibrary.simpleMessage(
      "Please enter your email",
    ),
    "pleaseEnterYourFirstName": MessageLookupByLibrary.simpleMessage(
      "Please enter your first name",
    ),
    "pleaseEnterYourLastName": MessageLookupByLibrary.simpleMessage(
      "Please enter your last name",
    ),
    "pleaseEnterYourName": MessageLookupByLibrary.simpleMessage(
      "Please enter your name",
    ),
    "pleaseEnterYourNewPassword": MessageLookupByLibrary.simpleMessage(
      "Please enter your new password",
    ),
    "pleaseEnterYourOldPassword": MessageLookupByLibrary.simpleMessage(
      "Please enter your old password",
    ),
    "pleaseEnterYourPassword": MessageLookupByLibrary.simpleMessage(
      "Please enter your password",
    ),
    "pleaseEnterYourPhoneNumber": MessageLookupByLibrary.simpleMessage(
      "Please enter your phone number",
    ),
    "pleaseFillAllFields": MessageLookupByLibrary.simpleMessage(
      "Please fill all fields",
    ),
    "pleaseSelectAnImage": MessageLookupByLibrary.simpleMessage(
      "Please select an image",
    ),
    "pleaseSelectSection": MessageLookupByLibrary.simpleMessage(
      "Please select a section",
    ),
    "previous_orders": MessageLookupByLibrary.simpleMessage("Previous Orders"),
    "price": MessageLookupByLibrary.simpleMessage("Price"),
    "priceMustBeAdded": MessageLookupByLibrary.simpleMessage(
      "Price must be added",
    ),
    "pricePerMonth": m18,
    "privacyAndCondition": MessageLookupByLibrary.simpleMessage(
      "Our Privacy and Condition",
    ),
    "privacyPolicyLink": MessageLookupByLibrary.simpleMessage("Privacy Policy"),
    "privacy_policy": MessageLookupByLibrary.simpleMessage("Privacy Policy"),
    "privacy_policy_description": MessageLookupByLibrary.simpleMessage(
      "At Taskura Provider, we respect your privacy and are committed to protecting your personal data. We only collect the information necessary to provide and improve our service, such as your name, phone number, and location. Your information will not be shared with any third parties outside of the service provision context, and it is stored using advanced security systems. By using the application, you agree to this privacy policy, and we will notify you of any future changes to this policy.",
    ),
    "privateBeachAccess": MessageLookupByLibrary.simpleMessage(
      "Private Beach Access",
    ),
    "privateChatDescription": MessageLookupByLibrary.simpleMessage(
      "Private chat",
    ),
    "profile": MessageLookupByLibrary.simpleMessage("Profile"),
    "profileMessage": MessageLookupByLibrary.simpleMessage("Message"),
    "profileRecentCalls": MessageLookupByLibrary.simpleMessage("Recent calls"),
    "profileUpdatedSuccessfully": MessageLookupByLibrary.simpleMessage(
      "Profile updated successfully",
    ),
    "propertyDescription": MessageLookupByLibrary.simpleMessage(
      "Property Description",
    ),
    "propertyDescriptionMustBeAdded": MessageLookupByLibrary.simpleMessage(
      "Property description must be added",
    ),
    "propertyDetails": MessageLookupByLibrary.simpleMessage("Property Details"),
    "propertyImages": MessageLookupByLibrary.simpleMessage("Property Images"),
    "propertyImagesMustBeAdded": MessageLookupByLibrary.simpleMessage(
      "Property Images Must Be Added",
    ),
    "propertyType": MessageLookupByLibrary.simpleMessage("Property Type"),
    "proximityToHospitals": MessageLookupByLibrary.simpleMessage(
      "Proximity to Hospitals",
    ),
    "proximityToParks": MessageLookupByLibrary.simpleMessage(
      "Proximity to Parks",
    ),
    "proximityToPublicTransport": MessageLookupByLibrary.simpleMessage(
      "Proximity to Public Transport",
    ),
    "proximityToSchools": MessageLookupByLibrary.simpleMessage(
      "Proximity to Schools",
    ),
    "proximityToShoppingCenters": MessageLookupByLibrary.simpleMessage(
      "Proximity to Shopping Centers",
    ),
    "publicAuctions": MessageLookupByLibrary.simpleMessage("Public Auctions"),
    "quantity": MessageLookupByLibrary.simpleMessage("Quantity"),
    "quickConnection": MessageLookupByLibrary.simpleMessage("Quick Connection"),
    "quickLogin": MessageLookupByLibrary.simpleMessage("Quick Login"),
    "rating": m19,
    "ratings": MessageLookupByLibrary.simpleMessage("Ratings"),
    "readyToExplore": MessageLookupByLibrary.simpleMessage("Ready to explore?"),
    "realEstateOffices": MessageLookupByLibrary.simpleMessage(
      "Real Estate Offices",
    ),
    "realEstates": MessageLookupByLibrary.simpleMessage("Real Estates"),
    "realStateOffices": MessageLookupByLibrary.simpleMessage(
      "Real state offices",
    ),
    "reasonForCall": MessageLookupByLibrary.simpleMessage("Call Reason"),
    "receiverLabel": MessageLookupByLibrary.simpleMessage("Receiver"),
    "receptionArea": MessageLookupByLibrary.simpleMessage("Reception Area"),
    "recordVoice": MessageLookupByLibrary.simpleMessage("Record voice"),
    "recyclingServices": MessageLookupByLibrary.simpleMessage(
      "Recycling Services",
    ),
    "region": MessageLookupByLibrary.simpleMessage("Region"),
    "register": MessageLookupByLibrary.simpleMessage("Register"),
    "registerAsOffice": MessageLookupByLibrary.simpleMessage(
      "Real Estate Company",
    ),
    "registerAsUser": MessageLookupByLibrary.simpleMessage("User"),
    "registrationByPhoneNumber": MessageLookupByLibrary.simpleMessage(
      "Registration by phone number",
    ),
    "registrationSuccessful": MessageLookupByLibrary.simpleMessage(
      "Registration successful",
    ),
    "reject": MessageLookupByLibrary.simpleMessage("Reject"),
    "rejected": MessageLookupByLibrary.simpleMessage("Rejected"),
    "rememberMe": MessageLookupByLibrary.simpleMessage("Remember Me"),
    "remember_me": MessageLookupByLibrary.simpleMessage("Remember Me"),
    "rent": MessageLookupByLibrary.simpleMessage("Rent"),
    "rentalPrice": MessageLookupByLibrary.simpleMessage("Rental price"),
    "reportAlsoBlock": MessageLookupByLibrary.simpleMessage(
      "Also block this user",
    ),
    "reportDetailsHint": MessageLookupByLibrary.simpleMessage(
      "Add details (optional)",
    ),
    "reportMessage": MessageLookupByLibrary.simpleMessage("Report message"),
    "reportReasonHarassment": MessageLookupByLibrary.simpleMessage(
      "Harassment or bullying",
    ),
    "reportReasonImpersonation": MessageLookupByLibrary.simpleMessage(
      "Impersonation or fake account",
    ),
    "reportReasonInappropriate": MessageLookupByLibrary.simpleMessage(
      "Inappropriate or offensive content",
    ),
    "reportReasonOther": MessageLookupByLibrary.simpleMessage("Something else"),
    "reportReasonSpam": MessageLookupByLibrary.simpleMessage("Spam"),
    "reportSent": MessageLookupByLibrary.simpleMessage(
      "Thanks. Our team will review your report.",
    ),
    "reportSubmit": MessageLookupByLibrary.simpleMessage("Send report"),
    "reportSubtitle": MessageLookupByLibrary.simpleMessage(
      "Tell us what\'s wrong. Our team reviews every report within 24 hours.",
    ),
    "reportUser": MessageLookupByLibrary.simpleMessage("Report user"),
    "request": MessageLookupByLibrary.simpleMessage("request"),
    "requestSchedule": MessageLookupByLibrary.simpleMessage("Request Schedule"),
    "request_details": MessageLookupByLibrary.simpleMessage("Request Details"),
    "requests": MessageLookupByLibrary.simpleMessage("Requests"),
    "resend": MessageLookupByLibrary.simpleMessage("Resend?"),
    "resendOtp": MessageLookupByLibrary.simpleMessage("Resend OTP"),
    "reset_password": MessageLookupByLibrary.simpleMessage("Reset Password"),
    "restrooms": MessageLookupByLibrary.simpleMessage("Restrooms"),
    "retryLabel": MessageLookupByLibrary.simpleMessage("Retry"),
    "rooftopDeck": MessageLookupByLibrary.simpleMessage("Rooftop Deck"),
    "saled": MessageLookupByLibrary.simpleMessage("Saled"),
    "saunaSteamRoom": MessageLookupByLibrary.simpleMessage("Sauna/Steam Room"),
    "save": MessageLookupByLibrary.simpleMessage("Save"),
    "scheduleAgain": MessageLookupByLibrary.simpleMessage("Schedule again"),
    "scheduleCall": MessageLookupByLibrary.simpleMessage("Schedule Call"),
    "scheduleCallType": MessageLookupByLibrary.simpleMessage("Call type"),
    "scheduleConfirmDuration": MessageLookupByLibrary.simpleMessage(
      "Confirm duration",
    ),
    "scheduleConfirmReason": MessageLookupByLibrary.simpleMessage(
      "Confirm reason",
    ),
    "scheduleCustomDurationSubtitle": MessageLookupByLibrary.simpleMessage(
      "Set the call length in minutes",
    ),
    "scheduleCustomDurationTitle": MessageLookupByLibrary.simpleMessage(
      "Custom duration",
    ),
    "scheduleDateTime": MessageLookupByLibrary.simpleMessage("Date & time"),
    "scheduleDetails": MessageLookupByLibrary.simpleMessage("Details"),
    "scheduleMinutes": MessageLookupByLibrary.simpleMessage("minutes"),
    "scheduleNewCall": MessageLookupByLibrary.simpleMessage(
      "New scheduled call",
    ),
    "scheduleOpenDuration": MessageLookupByLibrary.simpleMessage(
      "Open duration",
    ),
    "scheduleOpenDurationHint": MessageLookupByLibrary.simpleMessage(
      "No time limit — talk as long as you need",
    ),
    "schedulePickDate": MessageLookupByLibrary.simpleMessage("Pick a date"),
    "schedulePickTime": MessageLookupByLibrary.simpleMessage("Pick a time"),
    "scheduleReasonHint": MessageLookupByLibrary.simpleMessage(
      "Write the reason for the call",
    ),
    "scheduleReasonShownBeforeAnswer": MessageLookupByLibrary.simpleMessage(
      "The reason is shown to the other person before they answer",
    ),
    "scheduleSaveReason": MessageLookupByLibrary.simpleMessage("Save reason"),
    "scheduleShort": MessageLookupByLibrary.simpleMessage("Schedule"),
    "scheduleTimeInPast": MessageLookupByLibrary.simpleMessage(
      "Please choose a time in the future",
    ),
    "scheduleVoice": MessageLookupByLibrary.simpleMessage("Voice"),
    "scheduleWriteAnotherReason": MessageLookupByLibrary.simpleMessage(
      "Write another reason",
    ),
    "scheduleWriteReasonTitle": MessageLookupByLibrary.simpleMessage(
      "Write the call reason",
    ),
    "schedule_order": MessageLookupByLibrary.simpleMessage("Schedule Order"),
    "scheduledCalls": MessageLookupByLibrary.simpleMessage("Scheduled Calls"),
    "scheduling": MessageLookupByLibrary.simpleMessage("Scheduling"),
    "scrollForMore": MessageLookupByLibrary.simpleMessage("Scroll for more"),
    "search": MessageLookupByLibrary.simpleMessage("Search"),
    "searchCountry": MessageLookupByLibrary.simpleMessage(
      "Search country or code",
    ),
    "searchFor": MessageLookupByLibrary.simpleMessage(
      "Search for name or number",
    ),
    "searchNow": MessageLookupByLibrary.simpleMessage("Search now"),
    "searchUsersHint": MessageLookupByLibrary.simpleMessage(
      "Search by name or phone...",
    ),
    "search_location": MessageLookupByLibrary.simpleMessage("Search"),
    "second_step": MessageLookupByLibrary.simpleMessage("Second Step"),
    "seconds": MessageLookupByLibrary.simpleMessage("seconds"),
    "secondsUnit": MessageLookupByLibrary.simpleMessage("sec"),
    "section": MessageLookupByLibrary.simpleMessage("Section"),
    "secure_payment": MessageLookupByLibrary.simpleMessage("Secure Payment"),
    "security24_7": MessageLookupByLibrary.simpleMessage("24/7 Security"),
    "securityServices": MessageLookupByLibrary.simpleMessage(
      "Security Services",
    ),
    "securitySystem": MessageLookupByLibrary.simpleMessage("Security System"),
    "selectAdType": MessageLookupByLibrary.simpleMessage("Select Ad Type"),
    "selectArea": MessageLookupByLibrary.simpleMessage("Select area"),
    "selectCountry": MessageLookupByLibrary.simpleMessage("Select country"),
    "selectDetailsAccurately": MessageLookupByLibrary.simpleMessage(
      "Select the area, purpose, type, and category accurately",
    ),
    "selectTheTypeOfAdYouWantToAdd": MessageLookupByLibrary.simpleMessage(
      "Select the type of ad you want to add",
    ),
    "selectType": MessageLookupByLibrary.simpleMessage("Select Type"),
    "select_location": MessageLookupByLibrary.simpleMessage("Select Location"),
    "selectedLocation": MessageLookupByLibrary.simpleMessage(
      "Selected Location",
    ),
    "sell": MessageLookupByLibrary.simpleMessage("Sell"),
    "seller_phone": MessageLookupByLibrary.simpleMessage("Seller Phone"),
    "send": MessageLookupByLibrary.simpleMessage("Send"),
    "sendInvitation": MessageLookupByLibrary.simpleMessage("Send Invitation"),
    "serviceFee": MessageLookupByLibrary.simpleMessage("Service Fee"),
    "service_advantages": MessageLookupByLibrary.simpleMessage(
      "Service Advantages",
    ),
    "service_description": MessageLookupByLibrary.simpleMessage(
      "With Cark, you no longer need to worry about tires! We offer high-quality tire replacement, wheel alignment, and wheel alignment services, delivered quickly and efficiently, whether at the center or at your location. You can choose from the best brands, and our technical teams guarantee safe installation and optimal performance for your vehicle, so you can drive with peace of mind.",
    ),
    "service_details": MessageLookupByLibrary.simpleMessage("Service Details"),
    "service_features": MessageLookupByLibrary.simpleMessage(
      "Service Features",
    ),
    "service_fee": MessageLookupByLibrary.simpleMessage("Service Fee"),
    "service_price": MessageLookupByLibrary.simpleMessage("Service Price"),
    "service_review": MessageLookupByLibrary.simpleMessage("Service Review"),
    "services": MessageLookupByLibrary.simpleMessage("Services"),
    "sessionExpiredMessage": MessageLookupByLibrary.simpleMessage(
      "Your session has expired. Please log in again to continue.",
    ),
    "sessionExpiredTitle": MessageLookupByLibrary.simpleMessage(
      "Session expired",
    ),
    "sessionInformation": MessageLookupByLibrary.simpleMessage(
      "Session Information",
    ),
    "settings": MessageLookupByLibrary.simpleMessage("Settings"),
    "sewageSystem": MessageLookupByLibrary.simpleMessage("Sewage System"),
    "share": MessageLookupByLibrary.simpleMessage("Share"),
    "shareLink": m20,
    "sharedGym": MessageLookupByLibrary.simpleMessage("Shared Gym"),
    "sharedPool": MessageLookupByLibrary.simpleMessage("Shared Pool"),
    "skip": MessageLookupByLibrary.simpleMessage("Skip"),
    "smartHomeFeatures": MessageLookupByLibrary.simpleMessage(
      "Smart Home Features",
    ),
    "snapchat": MessageLookupByLibrary.simpleMessage("Snapchat"),
    "socialMediaLinks": MessageLookupByLibrary.simpleMessage(
      "Social Media Links",
    ),
    "solarPower": MessageLookupByLibrary.simpleMessage("Solar Power"),
    "sold": MessageLookupByLibrary.simpleMessage("Sold"),
    "somethingWentWrong": MessageLookupByLibrary.simpleMessage(
      "Something went wrong",
    ),
    "spare_parts": MessageLookupByLibrary.simpleMessage("Spare Parts"),
    "start": MessageLookupByLibrary.simpleMessage("Start"),
    "startCall": MessageLookupByLibrary.simpleMessage("Start Call"),
    "startTime": MessageLookupByLibrary.simpleMessage("Start Time"),
    "startYourJourney": MessageLookupByLibrary.simpleMessage(
      "Start your journey to connect without \nlimits – join now and get closer to those who matter most.",
    ),
    "start_date": MessageLookupByLibrary.simpleMessage("Start Date"),
    "start_time": MessageLookupByLibrary.simpleMessage("Start Time"),
    "status": MessageLookupByLibrary.simpleMessage("Status"),
    "statusLabel": MessageLookupByLibrary.simpleMessage("Status"),
    "stc_pay": MessageLookupByLibrary.simpleMessage("STC Pay"),
    "step1": MessageLookupByLibrary.simpleMessage("Step 1 - Complete Booking"),
    "step2": MessageLookupByLibrary.simpleMessage("Step 2 - Select Location"),
    "step3": MessageLookupByLibrary.simpleMessage(
      "Step 3 - Review Information",
    ),
    "storageSpace": MessageLookupByLibrary.simpleMessage("Storage Space"),
    "store": MessageLookupByLibrary.simpleMessage("Store"),
    "sub_total": MessageLookupByLibrary.simpleMessage("Subtotal"),
    "subject": MessageLookupByLibrary.simpleMessage("Subject"),
    "submit": MessageLookupByLibrary.simpleMessage("Submit"),
    "submitReview": MessageLookupByLibrary.simpleMessage("Submit Review"),
    "subscribeNow": MessageLookupByLibrary.simpleMessage("Subscribe now"),
    "subscribeSuccess": MessageLookupByLibrary.simpleMessage(
      "Subscribe Success",
    ),
    "subtotal": MessageLookupByLibrary.simpleMessage("Sub Total"),
    "success": MessageLookupByLibrary.simpleMessage("Success"),
    "support": MessageLookupByLibrary.simpleMessage("Technical Support"),
    "swimmingPool": MessageLookupByLibrary.simpleMessage("Swimming Pool"),
    "switchCameraTooltip": MessageLookupByLibrary.simpleMessage(
      "Switch camera",
    ),
    "takePhoto": MessageLookupByLibrary.simpleMessage("Take photo"),
    "technical_support": MessageLookupByLibrary.simpleMessage(
      "Technical Support",
    ),
    "technician_services": MessageLookupByLibrary.simpleMessage(
      "Technician Services",
    ),
    "tennisBasketballCourt": MessageLookupByLibrary.simpleMessage(
      "Tennis/Basketball Court",
    ),
    "termsAgreePrefix": MessageLookupByLibrary.simpleMessage("I agree to the"),
    "termsAnd": MessageLookupByLibrary.simpleMessage("and"),
    "termsMustAccept": MessageLookupByLibrary.simpleMessage(
      "Please accept the Terms of Use to continue",
    ),
    "termsOfAddition": MessageLookupByLibrary.simpleMessage(
      "Terms of addition",
    ),
    "termsOfUseEulaSection": MessageLookupByLibrary.simpleMessage(
      "Terms of Use (EULA) & Content Guidelines",
    ),
    "termsOfUseLink": MessageLookupByLibrary.simpleMessage("Terms of Use"),
    "termsZeroTolerance": MessageLookupByLibrary.simpleMessage(
      "Abusive or objectionable content and users are not tolerated.",
    ),
    "termsZeroToleranceRule": MessageLookupByLibrary.simpleMessage(
      "1. Zero Tolerance for Objectionable Content: Users may not upload, transmit, or share any content that is offensive, defamatory, harassing, sexually explicit, hateful, or abusive. Any account violating this rule will be terminated immediately.\n\n2. Content Moderation & Reporting: Users can report objectionable messages or users directly in the app. All reports are investigated within 24 hours, and offending content will be removed promptly.\n\n3. Blocking Abusive Users: Users can block any user at any time. Blocked users cannot call, message, or view your profile.\n\n4. Account Deletion: Users can permanently delete their account and all data anytime from Settings → Delete Account.",
    ),
    "terms_and_conditions": MessageLookupByLibrary.simpleMessage(
      "Terms and Conditions",
    ),
    "terms_of_use": MessageLookupByLibrary.simpleMessage("Terms of Use"),
    "thank_you": MessageLookupByLibrary.simpleMessage(
      "Thank you for your time",
    ),
    "thanks_for_time": MessageLookupByLibrary.simpleMessage(
      "Thank you for your time",
    ),
    "third_step": MessageLookupByLibrary.simpleMessage("Third Step"),
    "tiktok": MessageLookupByLibrary.simpleMessage("TikTok"),
    "time": MessageLookupByLibrary.simpleMessage("Time"),
    "timeAgo": m21,
    "timeAgoDay": m22,
    "timeAgoHour": m23,
    "timeAgoMinute": m24,
    "tires_and_wheels": MessageLookupByLibrary.simpleMessage(
      "Tires and wheels",
    ),
    "tires_wheels": MessageLookupByLibrary.simpleMessage("Tires & Wheels"),
    "total": MessageLookupByLibrary.simpleMessage("Total"),
    "totalCost": MessageLookupByLibrary.simpleMessage("Total Cost"),
    "totalVat": MessageLookupByLibrary.simpleMessage("Total (VAT)"),
    "total_cost": MessageLookupByLibrary.simpleMessage("Total Cost"),
    "total_service_cost": MessageLookupByLibrary.simpleMessage(
      "Total Service Cost",
    ),
    "total_service_cost_with_vat": MessageLookupByLibrary.simpleMessage(
      "Total Service Cost (with VAT)",
    ),
    "track_order": MessageLookupByLibrary.simpleMessage("Track Order"),
    "trade": MessageLookupByLibrary.simpleMessage("Trade"),
    "trashCollection": MessageLookupByLibrary.simpleMessage("Trash Collection"),
    "tryAgain": MessageLookupByLibrary.simpleMessage("Try again"),
    "turnOffCamera": MessageLookupByLibrary.simpleMessage("Turn off camera"),
    "turnOffSpeaker": MessageLookupByLibrary.simpleMessage("Turn off speaker"),
    "turnOnCamera": MessageLookupByLibrary.simpleMessage("Turn on camera"),
    "turnOnSpeaker": MessageLookupByLibrary.simpleMessage("Turn on speaker"),
    "twitter": MessageLookupByLibrary.simpleMessage("Twitter"),
    "typeAMessage": MessageLookupByLibrary.simpleMessage("Type a message..."),
    "ugcPolicySummary": MessageLookupByLibrary.simpleMessage(
      "SnapCalls strictly enforces zero tolerance for objectionable, harmful, or abusive content and users. Abusive users will be immediately suspended and banned.",
    ),
    "ugcPolicyTitle": MessageLookupByLibrary.simpleMessage(
      "User Content & Zero-Tolerance Policy (Apple Guideline 1.2)",
    ),
    "un_known": MessageLookupByLibrary.simpleMessage("Unknown"),
    "unblockUser": MessageLookupByLibrary.simpleMessage("Unblock"),
    "unknownName": MessageLookupByLibrary.simpleMessage("Unknown name"),
    "unknownValue": MessageLookupByLibrary.simpleMessage("Unknown"),
    "unmuteAudio": MessageLookupByLibrary.simpleMessage("Unmute"),
    "unreadNotifications": MessageLookupByLibrary.simpleMessage(
      "Unread Notifications",
    ),
    "updateAd": MessageLookupByLibrary.simpleMessage("Update Ad"),
    "updateProfile": MessageLookupByLibrary.simpleMessage("Update profile"),
    "updates": MessageLookupByLibrary.simpleMessage("Updates"),
    "used": MessageLookupByLibrary.simpleMessage("Used"),
    "userBlocked": m25,
    "userNamePlaceholder": MessageLookupByLibrary.simpleMessage("User Name"),
    "userUnblocked": m26,
    "very_good": MessageLookupByLibrary.simpleMessage("Very Good"),
    "video": MessageLookupByLibrary.simpleMessage("Video"),
    "viewAll": MessageLookupByLibrary.simpleMessage("View all"),
    "voiceCall": MessageLookupByLibrary.simpleMessage("Voice Call"),
    "waitingForAnswer": MessageLookupByLibrary.simpleMessage(
      "Waiting for answer",
    ),
    "walkInCloset": MessageLookupByLibrary.simpleMessage("Walk-in Closet"),
    "walkingJoggingTrails": MessageLookupByLibrary.simpleMessage(
      "Walking/Jogging Trails",
    ),
    "warning": MessageLookupByLibrary.simpleMessage("Warning"),
    "waterEfficientFixtures": MessageLookupByLibrary.simpleMessage(
      "Water-Efficient Fixtures",
    ),
    "waterSupply": MessageLookupByLibrary.simpleMessage("Water Supply"),
    "welcome": MessageLookupByLibrary.simpleMessage("Welcome,"),
    "welcomeToCarak": MessageLookupByLibrary.simpleMessage("Welcome To Carak"),
    "whatsapp": MessageLookupByLibrary.simpleMessage("Whatsapp"),
    "whatsappChat": MessageLookupByLibrary.simpleMessage("Whatsapp Chat"),
    "whatsappMessage": m27,
    "wheelchairAccessibility": MessageLookupByLibrary.simpleMessage(
      "Wheelchair Accessibility",
    ),
    "whereIsTheLocation": MessageLookupByLibrary.simpleMessage(
      "Where is the <a>location</a>?",
    ),
    "whyDoYouWantToDeleteThisAd": MessageLookupByLibrary.simpleMessage(
      "Why do you want to delete this ad?",
    ),
    "writeInSimpleArabic": MessageLookupByLibrary.simpleMessage(
      "Please write in simple and clear Arabic language",
    ),
    "yes": MessageLookupByLibrary.simpleMessage("Yes"),
    "youBlockedThisUser": MessageLookupByLibrary.simpleMessage(
      "You blocked this user. Unblock them to call or message.",
    ),
    "youHaveANewNotification": MessageLookupByLibrary.simpleMessage(
      "You have a new notification",
    ),
    "youHaveNoNotificationsYet": MessageLookupByLibrary.simpleMessage(
      "You have no notifications yet",
    ),
    "yourCarBrokeDown": MessageLookupByLibrary.simpleMessage(
      "Your car broke down? Don\'t worry, we will take you there",
    ),
    "yourPropertyHasBeenSuccessfullyAdded":
        MessageLookupByLibrary.simpleMessage(
          "Your property has been successfully added",
        ),
    "youtube": MessageLookupByLibrary.simpleMessage("YouTube"),
  };
}
