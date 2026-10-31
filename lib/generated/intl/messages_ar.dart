// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a ar locale. All the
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
  String get localeName => 'ar';

  static String m0(errCode, err) => "خطأ: ${errCode}, ${err}";

  static String m1(errCode) => "خطأ ${errCode}";

  static String m2(location) => "${location} بعيد عن موقعك";

  static String m3(name) => "حظر ${name}؟";

  static String m4(duration) => "تم إنهاء المكالمة. المدة: ${duration}";

  static String m5(time) => "متبقي ${time}";

  static String m6(name) => "الاتصال بـ ${name}";

  static String m7(planName) =>
      "هل أنت متأكد أنك تريد الاشتراك في باقة ${planName}؟";

  static String m8(phoneNumber) => "تم ارسال رمز OTP الي <a>${phoneNumber}</a>";

  static String m9(errCode) => "خطأ: ${errCode}";

  static String m10(count) => "الأعضاء النشطون: ${count}";

  static String m11(count) => "${count} أعضاء";

  static String m12(name) => "الهوست: ${name}";

  static String m13(userName) => "مرحبًا\n<a>${userName}</a>";

  static String m14(name) => "${name} يتصل بك";

  static String m15(name, link) =>
      "مرحباً ${name}! أستخدم تطبيق Snap Calls للدردشة والاتصال، انضم إليّ من هنا: ${link}";

  static String m16(phoneNumber) =>
      "تم ارسال رمز OTP الى <a>${phoneNumber}</a>";

  static String m17(example) =>
      "رقم الجوال غير صحيح لهذه الدولة. مثال: ${example}";

  static String m18(price) => "${price} <a>/شهر</a>";

  static String m19(ratingCount) => "${ratingCount} تقييم";

  static String m20(productId) =>
      "اطلع على هذا الإعلان https://akark.coddiv.com/product/${productId}";

  static String m21(count) =>
      "${Intl.plural(count, zero: 'الآن', one: 'منذ ثانية واحدة', two: 'منذ ثانيتين', other: 'منذ ${count} ثوانٍ')}";

  static String m22(count) =>
      "${Intl.plural(count, one: 'منذ يوم واحد', two: 'منذ يومين', other: 'منذ ${count} أيام')}";

  static String m23(count) =>
      "${Intl.plural(count, one: 'منذ ساعة واحدة', two: 'منذ ساعتين', other: 'منذ ${count} ساعات')}";

  static String m24(count) =>
      "${Intl.plural(count, one: 'منذ دقيقة واحدة', two: 'منذ دقيقتين', other: 'منذ ${count} دقائق')}";

  static String m25(name) => "تم حظر ${name}";

  static String m26(name) => "تم إلغاء حظر ${name}";

  static String m27(description, price, id) =>
      "مرحبًا، أنا مهتم بالعقار *${description}* المعروض بسعر *${price} دينار عراقي*. هل يمكنك تقديم المزيد من التفاصيل؟\nhttps://akark.coddiv.com/product/${id}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "A_fee_of_SAR_will_be_deducted_from_your_card":
        MessageLookupByLibrary.simpleMessage(
          "سيتم خصم مبلغ 3.67 ريال سعودي للتحقق من بطاقتك. سيتم استرداد المبلغ على الفور",
        ),
    "ErrorHandler_badGateway": MessageLookupByLibrary.simpleMessage(
      "بيانات غير صالحة، يرجى المحاولة مرة أخرى.",
    ),
    "ErrorHandler_badRequestError": MessageLookupByLibrary.simpleMessage(
      "طلب خاطئ. حاول مرة أخرى لاحقًا.",
    ),
    "ErrorHandler_cacheError": MessageLookupByLibrary.simpleMessage(
      "خطأ في التخزين المؤقت، حاول مرة أخرى لاحقًا.",
    ),
    "ErrorHandler_conflictError": MessageLookupByLibrary.simpleMessage(
      "تم العثور على تعارض، حاول مرة أخرى لاحقًا.",
    ),
    "ErrorHandler_connectionError": MessageLookupByLibrary.simpleMessage(
      "فشل الاتصال بالخادم.",
    ),
    "ErrorHandler_connectionTimeout": MessageLookupByLibrary.simpleMessage(
      "انتهت مهلة الاتصال بالخادم.",
    ),
    "ErrorHandler_connectionToServerFailed":
        MessageLookupByLibrary.simpleMessage(
          "فشل الاتصال بالخادم بسبب مشاكل في الشبكة.",
        ),
    "ErrorHandler_defaultError": MessageLookupByLibrary.simpleMessage(
      "حدث خطأ ما، حاول مرة أخرى لاحقًا.",
    ),
    "ErrorHandler_forbiddenError": MessageLookupByLibrary.simpleMessage(
      "طلب ممنوع. حاول مرة أخرى لاحقًا.",
    ),
    "ErrorHandler_internalServerError": MessageLookupByLibrary.simpleMessage(
      "حدث خطأ ما، حاول مرة أخرى لاحقًا.",
    ),
    "ErrorHandler_methodNotAllowedError": MessageLookupByLibrary.simpleMessage(
      "غير مدعوم، يرجى المحاولة مرة أخرى لاحقًا.",
    ),
    "ErrorHandler_movedPermanently": MessageLookupByLibrary.simpleMessage(
      "هذا الرابط لم يعد متاحًا.",
    ),
    "ErrorHandler_multipleChoices": MessageLookupByLibrary.simpleMessage(
      "اختر خيارًا للاستمرار.",
    ),
    "ErrorHandler_noContent": MessageLookupByLibrary.simpleMessage(
      "نجاح ولكن لا يوجد محتوى.",
    ),
    "ErrorHandler_noInternetError": MessageLookupByLibrary.simpleMessage(
      "يرجى التحقق من اتصال الإنترنت لديك.",
    ),
    "ErrorHandler_notFoundError": MessageLookupByLibrary.simpleMessage(
      "الرابط غير موجود، حاول مرة أخرى لاحقًا.",
    ),
    "ErrorHandler_paymentRequired": MessageLookupByLibrary.simpleMessage(
      "الدفع مطلوب.",
    ),
    "ErrorHandler_permanentRedirect": MessageLookupByLibrary.simpleMessage(
      "إعادة توجيه دائمة، لن يتغير الأسلوب والجسم.",
    ),
    "ErrorHandler_receiveTimeout": MessageLookupByLibrary.simpleMessage(
      "انتهت مهلة الاستقبال في الاتصال بالخادم.",
    ),
    "ErrorHandler_requestError": MessageLookupByLibrary.simpleMessage(
      "تم إلغاء الطلب إلى الخادم.",
    ),
    "ErrorHandler_sendTimeout": MessageLookupByLibrary.simpleMessage(
      "انتهت مهلة الإرسال في الاتصال بالخادم.",
    ),
    "ErrorHandler_serviceUnavailable": MessageLookupByLibrary.simpleMessage(
      "الخادم تحت الصيانة.",
    ),
    "ErrorHandler_somethingWentWrong": MessageLookupByLibrary.simpleMessage(
      "حدث خطأ ما",
    ),
    "ErrorHandler_success": MessageLookupByLibrary.simpleMessage("نجاح"),
    "ErrorHandler_timeoutError": MessageLookupByLibrary.simpleMessage(
      "انتهت المهلة، حاول مرة أخرى لاحقًا.",
    ),
    "ErrorHandler_tooManyRequests": MessageLookupByLibrary.simpleMessage(
      "عدد كبير جدًا من الطلبات. يرجى المحاولة مرة أخرى لاحقًا.",
    ),
    "ErrorHandler_unauthorizedError": MessageLookupByLibrary.simpleMessage(
      "المستخدم غير مصرح له، حاول مرة أخرى لاحقًا.",
    ),
    "ErrorHandler_unavailableForLegalReasons":
        MessageLookupByLibrary.simpleMessage(
          "تم حظر الوصول إلى هذا المورد لأسباب قانونية.",
        ),
    "ErrorHandler_unknownError": MessageLookupByLibrary.simpleMessage(
      "حدث خطأ ما، حاول مرة أخرى لاحقًا.",
    ),
    "ErrorHandler_unknownErrorOccurred": MessageLookupByLibrary.simpleMessage(
      "حدث خطأ غير معروف.",
    ),
    "ErrorHandler_unprocessableContentError":
        MessageLookupByLibrary.simpleMessage(
          "بيانات غير قابلة للمعالجة، تحقق منها وحاول مرة أخرى.",
        ),
    "ErrorWidgets_errorCode": MessageLookupByLibrary.simpleMessage("رمز الخطأ"),
    "ErrorWidgets_errorContext": MessageLookupByLibrary.simpleMessage(
      "سياق الخطأ",
    ),
    "ErrorWidgets_errorOccurred": MessageLookupByLibrary.simpleMessage(
      "حدث خطأ!",
    ),
    "ErrorWidgets_errorSummary": MessageLookupByLibrary.simpleMessage(
      "ملخص الخطأ",
    ),
    "ErrorWidgets_exception": MessageLookupByLibrary.simpleMessage("استثناء"),
    "GeneralMessages_error": m0,
    "GeneralMessages_noImageAvailable": MessageLookupByLibrary.simpleMessage(
      "لا توجد صورة متاحة",
    ),
    "GeneralMessages_stateError": m1,
    "New": MessageLookupByLibrary.simpleMessage("جديد"),
    "NoInternetWidget_checkInternetConnection":
        MessageLookupByLibrary.simpleMessage(
          "هناك خطأ في الاتصال، يرجى المحاولة مرة أخرى بعد قليل",
        ),
    "NoInternetWidget_noInternetConnection":
        MessageLookupByLibrary.simpleMessage("لا يوجد اتصال بالإنترنت"),
    "aboutUs": MessageLookupByLibrary.simpleMessage("من نحن"),
    "about_app": MessageLookupByLibrary.simpleMessage("عن التطبيق"),
    "about_app_description": MessageLookupByLibrary.simpleMessage(
      "\"تاسكورا بروفايدر\" هو تطبيق شامل يربطك بمجموعة واسعة من مزودي الخدمات المنزلية والفنية بكل سهولة واحترافية. سواء كنت بحاجة إلى سباك، فني أجهزة منزلية، مختص في الإلكترونيات، أو أي خدمة أخرى، يوفر لك التطبيق تجربة مرنة وآمنة لحجز الخدمة المناسبة في الوقت الذي تختاره. يهدف \"رغوة بروفايدر\" إلى تسهيل حياتك اليومية من خلال واجهة استخدام بسيطة، وتقييمات شفافة لمزودي الخدمة، وتحديثات لحظية لحالة الطلب.",
    ),
    "accept": MessageLookupByLibrary.simpleMessage("قبول"),
    "accountDeleted": MessageLookupByLibrary.simpleMessage("تم حذف حسابك"),
    "account_settings": MessageLookupByLibrary.simpleMessage("إعدادات الحساب"),
    "ad": MessageLookupByLibrary.simpleMessage("اعلان"),
    "adDescription": MessageLookupByLibrary.simpleMessage("وصف الاعلان"),
    "adTitle": MessageLookupByLibrary.simpleMessage("عنوان الاعلان"),
    "addAnAd": MessageLookupByLibrary.simpleMessage("أضافة اعلان"),
    "addImages": MessageLookupByLibrary.simpleMessage("اضافة صور"),
    "addMore": MessageLookupByLibrary.simpleMessage("إضافة المزيد"),
    "addNewCategory": MessageLookupByLibrary.simpleMessage("أضف فئة جديدة"),
    "addPhotosOfYourProperty": MessageLookupByLibrary.simpleMessage(
      "أضف <a>صورًا</a> لعقارك",
    ),
    "addToContacts": MessageLookupByLibrary.simpleMessage(
      "اضف الى جهات اتصالك",
    ),
    "addYourReview": MessageLookupByLibrary.simpleMessage("أضف تقييمك"),
    "add_coupon_code": MessageLookupByLibrary.simpleMessage("اضف رمز القسيمه"),
    "address": MessageLookupByLibrary.simpleMessage("العنوان"),
    "agree_terms": MessageLookupByLibrary.simpleMessage(
      "اوافق على الشروط والأحكام",
    ),
    "airConditioning": MessageLookupByLibrary.simpleMessage("التكييف"),
    "alerts": MessageLookupByLibrary.simpleMessage("التنبيهات"),
    "all": MessageLookupByLibrary.simpleMessage("الكل"),
    "allScheduledCalls": MessageLookupByLibrary.simpleMessage(
      "كل المكالمات المجدولة",
    ),
    "allUsers": MessageLookupByLibrary.simpleMessage("جميع المستخدمين"),
    "almostDoneContinueFillingOutTheInformation":
        MessageLookupByLibrary.simpleMessage(
          "اقتربنا من الانتهاء. تابع ملء المعلومات",
        ),
    "alreadyHaveAnAccount": MessageLookupByLibrary.simpleMessage(
      "لدي حساب بالفعل,",
    ),
    "amount_reserved": MessageLookupByLibrary.simpleMessage(
      "حجز المبلغ عبر Xescrow",
    ),
    "approved": MessageLookupByLibrary.simpleMessage("مقبول"),
    "areYouSureYouWantToCloseTheApp": MessageLookupByLibrary.simpleMessage(
      "هل أنت متأكد أنك تريد إغلاق التطبيق؟",
    ),
    "areYouSureYouWantToDeleteYourAccount":
        MessageLookupByLibrary.simpleMessage(
          "هل أنت متأكد أنك تريد حذف حسابك؟",
        ),
    "are_you_sure_exit": MessageLookupByLibrary.simpleMessage(
      "هل انت متأكد انك تريد الخروج؟",
    ),
    "attachDocument": MessageLookupByLibrary.simpleMessage("مستند"),
    "attachFile": MessageLookupByLibrary.simpleMessage("إرفاق ملف"),
    "auction": MessageLookupByLibrary.simpleMessage("مزاد"),
    "auctions": MessageLookupByLibrary.simpleMessage("المزادات"),
    "audioType": MessageLookupByLibrary.simpleMessage("صوتي"),
    "awayFromYourLocation": m2,
    "back": MessageLookupByLibrary.simpleMessage("عودة"),
    "bad": MessageLookupByLibrary.simpleMessage("سيئ"),
    "balcony": MessageLookupByLibrary.simpleMessage("شرفة"),
    "balconyTerrace": MessageLookupByLibrary.simpleMessage("شرفة / تراس"),
    "bank_card_number": MessageLookupByLibrary.simpleMessage(
      "رقم البطاقة البنكية",
    ),
    "bank_details": MessageLookupByLibrary.simpleMessage("البيانات البنكية"),
    "bathroom": MessageLookupByLibrary.simpleMessage("حمام"),
    "bbqArea": MessageLookupByLibrary.simpleMessage("منطقة شواء"),
    "beTheFirstToReviewThisProperty": MessageLookupByLibrary.simpleMessage(
      "كن أول من يراجع هذا العقار",
    ),
    "bedroom": MessageLookupByLibrary.simpleMessage("غرفة نوم"),
    "bestConstructionCompanies": MessageLookupByLibrary.simpleMessage(
      "أفضل شركات البناء",
    ),
    "betterCallManagement": MessageLookupByLibrary.simpleMessage(
      "ادارة افضل للمكالمات، انتاجية افضل",
    ),
    "bikeStorage": MessageLookupByLibrary.simpleMessage("موقف دراجات"),
    "bio": MessageLookupByLibrary.simpleMessage("نبذة"),
    "blockConfirmMessage": MessageLookupByLibrary.simpleMessage(
      "لن يتمكن من الاتصال بك أو مراسلتك، ولن يظهر في قوائمك. يمكنك إلغاء الحظر في أي وقت من الإعدادات.",
    ),
    "blockConfirmTitle": m3,
    "blockUser": MessageLookupByLibrary.simpleMessage("حظر المستخدم"),
    "blockedUsers": MessageLookupByLibrary.simpleMessage(
      "المستخدمون المحظورون",
    ),
    "blog": MessageLookupByLibrary.simpleMessage("المدونة"),
    "bookmarks": MessageLookupByLibrary.simpleMessage("المفضلة"),
    "brief": MessageLookupByLibrary.simpleMessage("ملخص"),
    "buy": MessageLookupByLibrary.simpleMessage("بيع"),
    "buyerInformation": MessageLookupByLibrary.simpleMessage("معلومات المشتري"),
    "buyer_information": MessageLookupByLibrary.simpleMessage(
      "معلومات المشتري",
    ),
    "cableTV": MessageLookupByLibrary.simpleMessage("التلفزيون الكابلي"),
    "cafeteria": MessageLookupByLibrary.simpleMessage("كافتيريا"),
    "call": MessageLookupByLibrary.simpleMessage("اتصل"),
    "callBalance": MessageLookupByLibrary.simpleMessage("رصيد المكالمات"),
    "callDecline": MessageLookupByLibrary.simpleMessage("رفض"),
    "callDetails": MessageLookupByLibrary.simpleMessage("تفاصيل المكالمة"),
    "callDuration": MessageLookupByLibrary.simpleMessage("مدة المكالمة"),
    "callEndedWithDuration": m4,
    "callEndsIn30Seconds": MessageLookupByLibrary.simpleMessage(
      "ستنتهي المكالمة خلال ٣٠ ثانية",
    ),
    "callErrorMissingId": MessageLookupByLibrary.simpleMessage(
      "خطأ: لم يتم توفير معرف المكالمة",
    ),
    "callInformation": MessageLookupByLibrary.simpleMessage("معلومات المكالمة"),
    "callNotAnswered": MessageLookupByLibrary.simpleMessage("لم يتم الرد"),
    "callNotificationRationale": MessageLookupByLibrary.simpleMessage(
      "يحتاج SnapCalls إلى الإشعارات ليرنّ ويعرض المكالمات الواردة عندما يكون التطبيق مغلقًا.",
    ),
    "callNow": MessageLookupByLibrary.simpleMessage("اتصل الآن"),
    "callNowOnWhatsapp": MessageLookupByLibrary.simpleMessage(
      "اتصل الآن على واتساب",
    ),
    "callReasonHint": MessageLookupByLibrary.simpleMessage(
      "مثال: مراجعة العرض الجديد",
    ),
    "callReasonNotSpecified": MessageLookupByLibrary.simpleMessage(
      "لا يوجد سبب محدد",
    ),
    "callReasonOptionalLabel": MessageLookupByLibrary.simpleMessage(
      "سبب الاتصال (اختياري)",
    ),
    "callStatusAccepted": MessageLookupByLibrary.simpleMessage("مقبولة"),
    "callStatusCancelled": MessageLookupByLibrary.simpleMessage("ملغاة"),
    "callStatusCompleted": MessageLookupByLibrary.simpleMessage("مكتملة"),
    "callStatusEnded": MessageLookupByLibrary.simpleMessage("انتهت"),
    "callStatusPending": MessageLookupByLibrary.simpleMessage("قيد الانتظار"),
    "callStatusRejected": MessageLookupByLibrary.simpleMessage("مرفوضة"),
    "callTimeIsUp": MessageLookupByLibrary.simpleMessage("انتهى وقت المكالمة"),
    "callTimeLeft": m5,
    "callTypeLabel": MessageLookupByLibrary.simpleMessage("نوع المكالمة"),
    "callTypeVideoCall": MessageLookupByLibrary.simpleMessage("مكالمة فيديو"),
    "callTypeVoiceCall": MessageLookupByLibrary.simpleMessage("مكالمة صوتية"),
    "callWithName": m6,
    "callerLabel": MessageLookupByLibrary.simpleMessage("المتصل"),
    "calls": MessageLookupByLibrary.simpleMessage("المكالمات"),
    "cancel": MessageLookupByLibrary.simpleMessage("الغاء"),
    "cancelCall": MessageLookupByLibrary.simpleMessage("إلغاء الاتصال"),
    "cannotCallYourself": MessageLookupByLibrary.simpleMessage(
      "لا يمكنك الاتصال بنفسك.",
    ),
    "carChargingStations": MessageLookupByLibrary.simpleMessage(
      "محطات شحن السيارات الكهربائية",
    ),
    "carak": MessageLookupByLibrary.simpleMessage("Carak"),
    "card_number": MessageLookupByLibrary.simpleMessage("رقم البطاقة البنكيه"),
    "categories": MessageLookupByLibrary.simpleMessage("الفئات"),
    "categoryName": MessageLookupByLibrary.simpleMessage("اسم الفئة"),
    "categoryNameHint": MessageLookupByLibrary.simpleMessage(
      "مثلاً: العمل، العائلة...",
    ),
    "changePassRequestSuccess": MessageLookupByLibrary.simpleMessage(
      "تم إرسال طلب تغيير كلمة المرور إلى المسؤولين، وسيتواصلون معك قريبًا",
    ),
    "changePassword": MessageLookupByLibrary.simpleMessage(
      "تعيين كلمة مرور جديدة",
    ),
    "changeStatus": MessageLookupByLibrary.simpleMessage("تغيير الحالة"),
    "change_language": MessageLookupByLibrary.simpleMessage("تغيير اللغة"),
    "changedMyMind": MessageLookupByLibrary.simpleMessage("غيرت رأيي"),
    "chat": MessageLookupByLibrary.simpleMessage("محادثة"),
    "chatQuickReplies": MessageLookupByLibrary.simpleMessage("ردود سريعة"),
    "chatQuickReplyBusy": MessageLookupByLibrary.simpleMessage("مشغول الآن."),
    "chatQuickReplyCallSoon": MessageLookupByLibrary.simpleMessage(
      "اتصل بعد قليل.",
    ),
    "chatQuickReplySchedule": MessageLookupByLibrary.simpleMessage(
      "خلّينا نحدد موعد.",
    ),
    "chats": MessageLookupByLibrary.simpleMessage("المحادثات"),
    "checkConnectionAndRetry": MessageLookupByLibrary.simpleMessage(
      "تحقق من اتصالك بالإنترنت وحاول مرة أخرى.",
    ),
    "checkOutThisAd": MessageLookupByLibrary.simpleMessage(
      "اطلع على هذا الإعلان",
    ),
    "checkPrivacy": MessageLookupByLibrary.simpleMessage(
      "من خلال إنشاء حساب، فإنك توافق على جميع شروطنا وأحكامنا",
    ),
    "chooseSection": MessageLookupByLibrary.simpleMessage("اختر القسم"),
    "clearSearch": MessageLookupByLibrary.simpleMessage("مسح البحث"),
    "clubhouse": MessageLookupByLibrary.simpleMessage("نادي اجتماعي"),
    "codeResend": MessageLookupByLibrary.simpleMessage(
      "تم ارسال الكود مرة اخرى",
    ),
    "codeResendError": MessageLookupByLibrary.simpleMessage(
      "حدث خطأ اثناء اعادة ارسال الكود",
    ),
    "come_back": MessageLookupByLibrary.simpleMessage("عودة"),
    "comment": MessageLookupByLibrary.simpleMessage("تعليق"),
    "common_cancel": MessageLookupByLibrary.simpleMessage("إلغاء"),
    "common_confirm": MessageLookupByLibrary.simpleMessage("تأكيد"),
    "common_error": MessageLookupByLibrary.simpleMessage("خطأ"),
    "common_next": MessageLookupByLibrary.simpleMessage("التالى"),
    "common_no": MessageLookupByLibrary.simpleMessage("لا"),
    "common_ok": MessageLookupByLibrary.simpleMessage("حسنًا"),
    "common_somethingWentWrong": MessageLookupByLibrary.simpleMessage(
      "حدث خطأ ما. يرجى إعادة تشغيل التطبيق.",
    ),
    "common_success": MessageLookupByLibrary.simpleMessage("نجاح"),
    "common_yes": MessageLookupByLibrary.simpleMessage("نعم"),
    "communityGarden": MessageLookupByLibrary.simpleMessage("حديقة مجتمعية"),
    "compareBetweenItems": MessageLookupByLibrary.simpleMessage(
      "مقارنة بين المنتجات",
    ),
    "complete_booking": MessageLookupByLibrary.simpleMessage(
      "اتمام عمليه الحجز",
    ),
    "conciergeService": MessageLookupByLibrary.simpleMessage("خدمة كونسيرج"),
    "conferenceRooms": MessageLookupByLibrary.simpleMessage("غرف اجتماعات"),
    "confirm": MessageLookupByLibrary.simpleMessage("تأكيد"),
    "confirmPassword": MessageLookupByLibrary.simpleMessage(
      "تاكيد كلمة المرور",
    ),
    "confirmSubscription": MessageLookupByLibrary.simpleMessage(
      "تأكيد الاشتراك",
    ),
    "confirmSubscriptionMessage": m7,
    "confirm_order": MessageLookupByLibrary.simpleMessage("تاكيد الطلب"),
    "confirm_password": MessageLookupByLibrary.simpleMessage(
      "تأكيد كلمة المرور الجديدة",
    ),
    "connecting": MessageLookupByLibrary.simpleMessage("جارٍ الاتصال..."),
    "constructionCompanies": MessageLookupByLibrary.simpleMessage(
      "شركات البناء",
    ),
    "contactAddedSuccessfully": MessageLookupByLibrary.simpleMessage(
      "تم إضافة جهة الاتصال بنجاح",
    ),
    "contactDetailsTitle": MessageLookupByLibrary.simpleMessage(
      "تفاصيل جهة الاتصال",
    ),
    "contactInformation": MessageLookupByLibrary.simpleMessage(
      "معلومات التواصل",
    ),
    "contactNotRegisteredMessage": MessageLookupByLibrary.simpleMessage(
      "قم بدعوته لتحميل التطبيق والتسجيل حتى تتمكنا من الدردشة والاتصال ببعضكما البعض.",
    ),
    "contactNotRegisteredTitle": MessageLookupByLibrary.simpleMessage(
      "لم ينضم بعد إلى Snap Calls",
    ),
    "contactStatusCheckFailed": MessageLookupByLibrary.simpleMessage(
      "تعذر التحقق مما إذا كان هذا الشخص قد انضم للتطبيق بعد.",
    ),
    "contactUs": MessageLookupByLibrary.simpleMessage("اتصل بنا"),
    "continueAsAGuest": MessageLookupByLibrary.simpleMessage("تابع كضيف"),
    "continueBtn": MessageLookupByLibrary.simpleMessage("متابعة"),
    "couldNotLoadImage": MessageLookupByLibrary.simpleMessage(
      "تعذر تحميل الصورة",
    ),
    "coupon_code": MessageLookupByLibrary.simpleMessage("اضف رمز القسيمة"),
    "createAd": MessageLookupByLibrary.simpleMessage("اضافة اعلان"),
    "createAdFormIndividuals": MessageLookupByLibrary.simpleMessage(
      "نموذج اضافة اعلان (افراد)",
    ),
    "createNewAccount": MessageLookupByLibrary.simpleMessage("انشاء حساب جديد"),
    "create_account": MessageLookupByLibrary.simpleMessage("انشاء حساب جديد"),
    "current_orders": MessageLookupByLibrary.simpleMessage("الطلبات الحاليه"),
    "customDuration": MessageLookupByLibrary.simpleMessage("مخصصة"),
    "cvv": MessageLookupByLibrary.simpleMessage("CVV رمز"),
    "cvv_code": MessageLookupByLibrary.simpleMessage("رمز CVV"),
    "data_review": MessageLookupByLibrary.simpleMessage("مراجعة البيانات"),
    "date": MessageLookupByLibrary.simpleMessage("التاريخ"),
    "dateToday": MessageLookupByLibrary.simpleMessage("اليوم"),
    "dateTomorrow": MessageLookupByLibrary.simpleMessage("غدًا"),
    "dateYesterday": MessageLookupByLibrary.simpleMessage("أمس"),
    "days": MessageLookupByLibrary.simpleMessage("أيام"),
    "defaultUserName": MessageLookupByLibrary.simpleMessage("مستخدم"),
    "deleteAccount": MessageLookupByLibrary.simpleMessage("حذف الحساب"),
    "deleteAccountConfirm": MessageLookupByLibrary.simpleMessage("حذف نهائي"),
    "deleteAccountMessage": MessageLookupByLibrary.simpleMessage(
      "سيتم حذف حسابك وملفك الشخصي وجهات الاتصال والمحادثات وسجل المكالمات نهائيًا. لا يمكن التراجع عن ذلك.",
    ),
    "deleteAccountTitle": MessageLookupByLibrary.simpleMessage("حذف حسابك؟"),
    "deleteAd": MessageLookupByLibrary.simpleMessage("حذف الإعلان"),
    "demoAccountA": MessageLookupByLibrary.simpleMessage(
      "حساب المراجع أ (+46700000001)",
    ),
    "demoAccountB": MessageLookupByLibrary.simpleMessage(
      "حساب المراجع ب (+46700000002)",
    ),
    "demoAccountSubtitle": MessageLookupByLibrary.simpleMessage(
      "انقر لتعبئة بيانات الحساب التجريبي تلقائيًا للمعاينة السريعة",
    ),
    "demoAccountsTitle": MessageLookupByLibrary.simpleMessage(
      "حسابات تجريبية (مراجعة آبل)",
    ),
    "didntReceiveTheVerificationCoderesendTheVerificationCode":
        MessageLookupByLibrary.simpleMessage(
          "لم تستلم رمز التحقق؟ <a>أعد إرسال رمز التحقق</a>",
        ),
    "displayAd": MessageLookupByLibrary.simpleMessage("عرض الإعلان"),
    "doNotLetTheCostStopYou": MessageLookupByLibrary.simpleMessage(
      "لاتخلي التكلفة توقفك .. مع كارك قسطناهالك",
    ),
    "doNotShowAgain": MessageLookupByLibrary.simpleMessage(
      "عدم اظهارها مرة اخرى",
    ),
    "dogPark": MessageLookupByLibrary.simpleMessage("حديقة للكلاب"),
    "dontHaveAnAccount": MessageLookupByLibrary.simpleMessage("ليس لدي حساب,"),
    "duration": MessageLookupByLibrary.simpleMessage("المدة"),
    "durationShort": MessageLookupByLibrary.simpleMessage("المدة"),
    "electricity": MessageLookupByLibrary.simpleMessage("الكهرباء"),
    "elevator": MessageLookupByLibrary.simpleMessage("مصعد"),
    "email": MessageLookupByLibrary.simpleMessage("البريد الإلكتروني"),
    "email_or_phone": MessageLookupByLibrary.simpleMessage(
      "البريد الالكتروني أو رقم الجوال",
    ),
    "emergency_services": MessageLookupByLibrary.simpleMessage("خدمات الطوارئ"),
    "emojis": MessageLookupByLibrary.simpleMessage("الرموز التعبيرية"),
    "emptyAddMembersMessage": MessageLookupByLibrary.simpleMessage(
      "جميع المستخدمين المتاحين موجودون بالفعل في هذه المجموعة.",
    ),
    "emptyAddMembersTitle": MessageLookupByLibrary.simpleMessage(
      "لا يوجد أحد لإضافته",
    ),
    "emptyBlockedMessage": MessageLookupByLibrary.simpleMessage(
      "الأشخاص الذين تحظرهم لا يمكنهم الاتصال بك أو مراسلتك. يمكنك حظر أي شخص من ملفه الشخصي أو المحادثة.",
    ),
    "emptyCallsMessage": MessageLookupByLibrary.simpleMessage(
      "سيظهر سجل مكالماتك هنا. ابدأ مكالمة صوتية أو مرئية من الصفحة الرئيسية.",
    ),
    "emptyCallsTitle": MessageLookupByLibrary.simpleMessage(
      "لا توجد مكالمات بعد",
    ),
    "emptyCategoryMessage": MessageLookupByLibrary.simpleMessage(
      "أضف جهة اتصال إلى هذا التصنيف أو اختر تصنيفًا آخر بالأعلى.",
    ),
    "emptyCategoryTitle": MessageLookupByLibrary.simpleMessage(
      "لا توجد جهات اتصال في هذا التصنيف",
    ),
    "emptyChatMessage": MessageLookupByLibrary.simpleMessage(
      "أرسل تحية لبدء المحادثة، أو قم بجدولة مكالمة.",
    ),
    "emptyChatTitle": MessageLookupByLibrary.simpleMessage("لا توجد رسائل بعد"),
    "emptyContactsMessage": MessageLookupByLibrary.simpleMessage(
      "أضف الأشخاص الذين تتواصل معهم كثيرًا واتصل بهم بلمسة واحدة.",
    ),
    "emptyContactsTitle": MessageLookupByLibrary.simpleMessage(
      "قائمة جهات الاتصال فارغة",
    ),
    "emptyGroupsAction": MessageLookupByLibrary.simpleMessage("إنشاء مجموعة"),
    "emptyGroupsMessage": MessageLookupByLibrary.simpleMessage(
      "أنشئ مجموعة للاتصال بعدة أشخاص في وقت واحد.",
    ),
    "emptyGroupsTitle": MessageLookupByLibrary.simpleMessage(
      "لا توجد مجموعات بعد",
    ),
    "emptyNotificationsMessage": MessageLookupByLibrary.simpleMessage(
      "ستظهر هنا تذكيرات المكالمات والمكالمات الفائتة والتحديثات.",
    ),
    "emptyNotificationsTitle": MessageLookupByLibrary.simpleMessage(
      "لا جديد حاليًا",
    ),
    "emptyPlansMessage": MessageLookupByLibrary.simpleMessage(
      "ستتوفر الباقات قريبًا. اسحب للأسفل للتحديث.",
    ),
    "emptyProfileCallsMessage": MessageLookupByLibrary.simpleMessage(
      "استخدم أزرار الاتصال بالأعلى لبدء مكالمة صوتية أو مرئية.",
    ),
    "emptyProfileCallsTitle": MessageLookupByLibrary.simpleMessage(
      "لا توجد مكالمات بينكما بعد",
    ),
    "emptyScheduledMessage": MessageLookupByLibrary.simpleMessage(
      "خطط لمكالمتك مسبقًا: اختر الشخص والوقت وسبب المكالمة، وسيتم تذكيركما عند حلول الموعد.",
    ),
    "emptyScheduledTitle": MessageLookupByLibrary.simpleMessage(
      "لا توجد مكالمات مجدولة بعد",
    ),
    "emptySearchMessage": MessageLookupByLibrary.simpleMessage(
      "جرّب اسمًا أو رقم جوال آخر.",
    ),
    "emptyUsersMessage": MessageLookupByLibrary.simpleMessage(
      "عندما ينضم أشخاص إلى SnapCalls سيظهرون هنا وستتمكن من الاتصال بهم صوتيًا أو مرئيًا.",
    ),
    "emptyUsersTitle": MessageLookupByLibrary.simpleMessage(
      "لا يوجد أحد هنا بعد",
    ),
    "endCallTooltip": MessageLookupByLibrary.simpleMessage("إنهاء المكالمة"),
    "endTime": MessageLookupByLibrary.simpleMessage("وقت الانتهاء"),
    "end_date": MessageLookupByLibrary.simpleMessage("نهايه التاريخ"),
    "end_time": MessageLookupByLibrary.simpleMessage("نهايه الوقت"),
    "energyEfficientAppliances": MessageLookupByLibrary.simpleMessage(
      "أجهزة موفرة للطاقة",
    ),
    "engineeringOffices": MessageLookupByLibrary.simpleMessage(
      "المكاتب الهندسية",
    ),
    "enterBasicDetails": MessageLookupByLibrary.simpleMessage(
      "اكتب المنطقة والغرض والنوع والتفاصيل",
    ),
    "enterConfirmationCode": MessageLookupByLibrary.simpleMessage(
      "أدخل رمز التأكيد",
    ),
    "enterDurationMinutes": MessageLookupByLibrary.simpleMessage(
      "أدخل عدد الدقائق",
    ),
    "enterNewPassword": MessageLookupByLibrary.simpleMessage(
      "ادخل كلمة المرور الجديدة",
    ),
    "enterOtpCode": MessageLookupByLibrary.simpleMessage("ادخل رمز OTP"),
    "enterPriceCorrectly": MessageLookupByLibrary.simpleMessage(
      "اكتب السعر بالشكل الصحيح (خانة اختيارية)",
    ),
    "enterThe4NumbersThatWereSentToYourPhone": m8,
    "enterTheCode": MessageLookupByLibrary.simpleMessage("أدخل الرمز"),
    "enterValidDuration": MessageLookupByLibrary.simpleMessage(
      "أدخل مدة صحيحة بالدقائق.",
    ),
    "environmentFacilities": MessageLookupByLibrary.simpleMessage(
      "البيئة/المرافق",
    ),
    "error": MessageLookupByLibrary.simpleMessage("خطأ"),
    "errorHandler_badGateway": MessageLookupByLibrary.simpleMessage(
      "بيانات غير صالحة. يرجى المحاولة مرة أخرى.",
    ),
    "errorHandler_badRequest": MessageLookupByLibrary.simpleMessage(
      "طلب غير صالح. حاول مرة أخرى لاحقًا.",
    ),
    "errorHandler_cacheError": MessageLookupByLibrary.simpleMessage(
      "خطأ في ذاكرة التخزين المؤقت. حاول مرة أخرى لاحقًا.",
    ),
    "errorHandler_conflict": MessageLookupByLibrary.simpleMessage(
      "تم العثور على تعارض. حاول مرة أخرى لاحقًا.",
    ),
    "errorHandler_connectionError": MessageLookupByLibrary.simpleMessage(
      "فشل الاتصال بالخادم.",
    ),
    "errorHandler_connectionTimeout": MessageLookupByLibrary.simpleMessage(
      "انتهت مهلة الاتصال بالخادم.",
    ),
    "errorHandler_forbidden": MessageLookupByLibrary.simpleMessage(
      "طلب محظور. حاول مرة أخرى لاحقًا.",
    ),
    "errorHandler_genericError": MessageLookupByLibrary.simpleMessage(
      "حدث خطأ ما. يرجى المحاولة مرة أخرى لاحقًا.",
    ),
    "errorHandler_internalServerError": MessageLookupByLibrary.simpleMessage(
      "حدث خطأ ما. يرجى المحاولة مرة أخرى لاحقًا.",
    ),
    "errorHandler_methodNotAllowed": MessageLookupByLibrary.simpleMessage(
      "غير مدعوم. يرجى المحاولة مرة أخرى لاحقًا.",
    ),
    "errorHandler_movedPermanently": MessageLookupByLibrary.simpleMessage(
      "لم يعد هذا الرابط متاحًا.",
    ),
    "errorHandler_multipleChoices": MessageLookupByLibrary.simpleMessage(
      "يرجى اختيار خيار للمتابعة.",
    ),
    "errorHandler_noContent": MessageLookupByLibrary.simpleMessage(
      "تم بنجاح ولكن بدون محتوى.",
    ),
    "errorHandler_noInternet": MessageLookupByLibrary.simpleMessage(
      "يرجى التحقق من اتصالك بالإنترنت.",
    ),
    "errorHandler_notFound": MessageLookupByLibrary.simpleMessage(
      "لم يتم العثور على الرابط. حاول مرة أخرى لاحقًا.",
    ),
    "errorHandler_paymentRequired": MessageLookupByLibrary.simpleMessage(
      "يتطلب الدفع.",
    ),
    "errorHandler_permanentRedirect": MessageLookupByLibrary.simpleMessage(
      "إعادة توجيه دائمة. لن تتغير الطريقة أو المحتوى.",
    ),
    "errorHandler_receiveTimeout": MessageLookupByLibrary.simpleMessage(
      "انتهت مهلة استقبال البيانات من الخادم.",
    ),
    "errorHandler_requestCancelled": MessageLookupByLibrary.simpleMessage(
      "تم إلغاء الطلب إلى الخادم.",
    ),
    "errorHandler_sendTimeout": MessageLookupByLibrary.simpleMessage(
      "انتهت مهلة إرسال البيانات إلى الخادم.",
    ),
    "errorHandler_serviceUnavailable": MessageLookupByLibrary.simpleMessage(
      "الخادم تحت الصيانة.",
    ),
    "errorHandler_somethingWentWrong": MessageLookupByLibrary.simpleMessage(
      "حدث خطأ ما.",
    ),
    "errorHandler_success": MessageLookupByLibrary.simpleMessage("نجاح"),
    "errorHandler_timeout": MessageLookupByLibrary.simpleMessage(
      "انتهت مهلة الطلب. حاول مرة أخرى لاحقًا.",
    ),
    "errorHandler_tooManyRequests": MessageLookupByLibrary.simpleMessage(
      "طلبات كثيرة جدًا. يرجى المحاولة مرة أخرى لاحقًا.",
    ),
    "errorHandler_unauthorized": MessageLookupByLibrary.simpleMessage(
      "المستخدم غير مصرح له. حاول مرة أخرى لاحقًا.",
    ),
    "errorHandler_unavailableForLegalReasons":
        MessageLookupByLibrary.simpleMessage("تم رفض الوصول لأسباب قانونية."),
    "errorHandler_unknownError": MessageLookupByLibrary.simpleMessage(
      "حدث خطأ غير معروف.",
    ),
    "errorHandler_unprocessableContent": MessageLookupByLibrary.simpleMessage(
      "بيانات غير قابلة للمعالجة. تحقق وحاول مرة أخرى.",
    ),
    "errorWidgets_errorCode": MessageLookupByLibrary.simpleMessage("رمز الخطأ"),
    "errorWidgets_errorContext": MessageLookupByLibrary.simpleMessage(
      "تفاصيل الخطأ",
    ),
    "errorWidgets_errorOccurred": MessageLookupByLibrary.simpleMessage(
      "حدث خطأ!",
    ),
    "errorWidgets_errorSummary": MessageLookupByLibrary.simpleMessage(
      "ملخص الخطأ",
    ),
    "errorWidgets_exception": MessageLookupByLibrary.simpleMessage("استثناء"),
    "evaluations": MessageLookupByLibrary.simpleMessage("التقييمات"),
    "eventSpaces": MessageLookupByLibrary.simpleMessage("مساحات للفعاليات"),
    "excellent": MessageLookupByLibrary.simpleMessage("ممتاز"),
    "expiry_date": MessageLookupByLibrary.simpleMessage("تاريخ انتهاء البطاقة"),
    "facebook": MessageLookupByLibrary.simpleMessage("فيسبوك"),
    "failedToLoadSections": MessageLookupByLibrary.simpleMessage(
      "فشل تحميل الأقسام",
    ),
    "failed_to_select_location": MessageLookupByLibrary.simpleMessage(
      "فشل تحديد الموقع",
    ),
    "fastCall": MessageLookupByLibrary.simpleMessage("اتصال سريع"),
    "featured": MessageLookupByLibrary.simpleMessage("مميز"),
    "featuredAd": MessageLookupByLibrary.simpleMessage("إعلان مميز"),
    "feedback": MessageLookupByLibrary.simpleMessage("كيف كانت تجربتكم معنا"),
    "fencedYard": MessageLookupByLibrary.simpleMessage("ساحة مسورة"),
    "findAHomeApartment": MessageLookupByLibrary.simpleMessage(
      "ابحث عن منزل أو شقة",
    ),
    "finish": MessageLookupByLibrary.simpleMessage("إنهاء"),
    "fireplace": MessageLookupByLibrary.simpleMessage("مدفأة"),
    "firstName": MessageLookupByLibrary.simpleMessage("الاسم الأول"),
    "first_step": MessageLookupByLibrary.simpleMessage("خطوه 1"),
    "forgot": MessageLookupByLibrary.simpleMessage("نسيت كلمة المرور"),
    "forgotPasswordQuestion": MessageLookupByLibrary.simpleMessage(
      "نسيت كلمة المرور؟",
    ),
    "forgotPasswordWord": MessageLookupByLibrary.simpleMessage(
      "نسيت كلمة المرور",
    ),
    "forgot_password": MessageLookupByLibrary.simpleMessage(
      "نسيت كلمة المرور؟",
    ),
    "full_name": MessageLookupByLibrary.simpleMessage("الاسم بالكامل"),
    "fullyFurnished": MessageLookupByLibrary.simpleMessage("مفروش بالكامل"),
    "gardenYard": MessageLookupByLibrary.simpleMessage("حديقة / ساحة"),
    "gasSupply": MessageLookupByLibrary.simpleMessage("إمدادات الغاز"),
    "gatedCommunity": MessageLookupByLibrary.simpleMessage("مجتمع مسور"),
    "general_error": m9,
    "good": MessageLookupByLibrary.simpleMessage("جيد"),
    "grandTotal": MessageLookupByLibrary.simpleMessage("المجموع الكلي"),
    "grand_total": MessageLookupByLibrary.simpleMessage(
      "الإجمالي (شامل الضريبة)",
    ),
    "greenBuildingCertification": MessageLookupByLibrary.simpleMessage(
      "شهادة البناء الأخضر (LEED، ENERGY STAR)",
    ),
    "groupActiveMembers": m10,
    "groupAdd": MessageLookupByLibrary.simpleMessage("إضافة"),
    "groupAddMember": MessageLookupByLibrary.simpleMessage("إضافة عضو"),
    "groupAddNew": MessageLookupByLibrary.simpleMessage("إضافة مجموعة جديدة"),
    "groupAddedSuccessfully": MessageLookupByLibrary.simpleMessage(
      "تمت إضافة المجموعة بنجاح",
    ),
    "groupCallBalance": MessageLookupByLibrary.simpleMessage(
      "رصيد المكالمات الجماعية",
    ),
    "groupCallEnded": MessageLookupByLibrary.simpleMessage(
      "انتهت مكالمة المجموعة",
    ),
    "groupCallStarted": MessageLookupByLibrary.simpleMessage(
      "بدأت مكالمة المجموعة",
    ),
    "groupCallTitle": MessageLookupByLibrary.simpleMessage("مكالمة جماعية"),
    "groupDescription": MessageLookupByLibrary.simpleMessage("الوصف"),
    "groupEndCall": MessageLookupByLibrary.simpleMessage("إنهاء"),
    "groupMemberAddedSuccessfully": MessageLookupByLibrary.simpleMessage(
      "تمت إضافة العضو بنجاح",
    ),
    "groupMembersCount": m11,
    "groupName": MessageLookupByLibrary.simpleMessage("اسم المجموعة"),
    "groupNameRequired": MessageLookupByLibrary.simpleMessage(
      "يرجى إدخال اسم المجموعة",
    ),
    "groupNoGroupsFound": MessageLookupByLibrary.simpleMessage(
      "لا توجد مجموعات",
    ),
    "groupOwner": m12,
    "groupSearchUsersHint": MessageLookupByLibrary.simpleMessage(
      "ابحث عن المستخدمين...",
    ),
    "groupStartCall": MessageLookupByLibrary.simpleMessage("ابدأ"),
    "groupUnknownOwner": MessageLookupByLibrary.simpleMessage("غير معروف"),
    "groupYou": MessageLookupByLibrary.simpleMessage("أنت"),
    "groups": MessageLookupByLibrary.simpleMessage("المجموعات"),
    "guestLabel": MessageLookupByLibrary.simpleMessage("ضيف"),
    "gymFitnessCenter": MessageLookupByLibrary.simpleMessage(
      "صالة رياضية / مركز لياقة بدنية",
    ),
    "heating": MessageLookupByLibrary.simpleMessage("التدفئة"),
    "hello": m13,
    "helloFillInTheDetailsOfYourProperty": MessageLookupByLibrary.simpleMessage(
      "مرحبًا، قم بملء تفاصيل <a>عقارك</a>",
    ),
    "highSpeedInternet": MessageLookupByLibrary.simpleMessage(
      "إنترنت عالي السرعة",
    ),
    "home": MessageLookupByLibrary.simpleMessage("الرئيسية"),
    "homeChooseContact": MessageLookupByLibrary.simpleMessage(
      "اختر الشخص لجدولة المكالمة",
    ),
    "homeContacts": MessageLookupByLibrary.simpleMessage("جهات الاتصال"),
    "homeLoadMore": MessageLookupByLibrary.simpleMessage("تحميل المزيد"),
    "homeNoContactsYet": MessageLookupByLibrary.simpleMessage(
      "لا توجد جهات اتصال بعد",
    ),
    "homeOffice": MessageLookupByLibrary.simpleMessage("مكتب منزلي"),
    "homeShowLess": MessageLookupByLibrary.simpleMessage("عرض أقل"),
    "homeTheater": MessageLookupByLibrary.simpleMessage("سينما منزلية"),
    "how_was_your_experience_with_us": MessageLookupByLibrary.simpleMessage(
      "كيف كانت تجربتكم معنا؟",
    ),
    "i_agree_on": MessageLookupByLibrary.simpleMessage("اوافق على"),
    "ignore": MessageLookupByLibrary.simpleMessage("تجاهل"),
    "includePropertyImagesOnly": MessageLookupByLibrary.simpleMessage(
      "ضع صور تخص العقار فقط (خانة اختيارية)",
    ),
    "incomingCallNotificationBody": m14,
    "incomingCallNotificationTitle": MessageLookupByLibrary.simpleMessage(
      "مكالمة واردة",
    ),
    "incomingVideoCall": MessageLookupByLibrary.simpleMessage(
      "مكالمة فيديو واردة",
    ),
    "incomingVoiceCall": MessageLookupByLibrary.simpleMessage(
      "مكالمة صوتية واردة",
    ),
    "indoorPool": MessageLookupByLibrary.simpleMessage("مسبح داخلي"),
    "instagram": MessageLookupByLibrary.simpleMessage("إنستغرام"),
    "instantAudioCall": MessageLookupByLibrary.simpleMessage("اتصال صوتي فوري"),
    "instantCallLabel": MessageLookupByLibrary.simpleMessage("اتصال فوري"),
    "instantVideoCall": MessageLookupByLibrary.simpleMessage(
      "اتصال فيديو فوري",
    ),
    "internetWiFi": MessageLookupByLibrary.simpleMessage(
      "الإنترنت / الواي فاي",
    ),
    "inviteMessage": m15,
    "iqd": MessageLookupByLibrary.simpleMessage("د.ع"),
    "join": MessageLookupByLibrary.simpleMessage("انضمام"),
    "kitchen": MessageLookupByLibrary.simpleMessage("مطبخ"),
    "language": MessageLookupByLibrary.simpleMessage("اللغة"),
    "lastName": MessageLookupByLibrary.simpleMessage("اسم الاخير"),
    "laundryRoom": MessageLookupByLibrary.simpleMessage("غرفة غسيل"),
    "leave_your_message": MessageLookupByLibrary.simpleMessage("اترك رسالتك"),
    "legalDivisions": MessageLookupByLibrary.simpleMessage("الشعب القانونية"),
    "livingRoom": MessageLookupByLibrary.simpleMessage("غرفة معيشة"),
    "loading": MessageLookupByLibrary.simpleMessage("جاري التحميل"),
    "locationAndUtilities": MessageLookupByLibrary.simpleMessage(
      "الموقع والخدمات",
    ),
    "locationPermissionIsDenied": MessageLookupByLibrary.simpleMessage(
      "تم رفض إذن الوصول إلى الموقع.",
    ),
    "locationServiceIsDisabled": MessageLookupByLibrary.simpleMessage(
      "خدمة الموقع معطلة.",
    ),
    "login": MessageLookupByLibrary.simpleMessage("تسجيل الدخول"),
    "logout": MessageLookupByLibrary.simpleMessage("تسجيل الخروج"),
    "maintenance_services": MessageLookupByLibrary.simpleMessage(
      "خدمات الصيانة",
    ),
    "markAllAsRead": MessageLookupByLibrary.simpleMessage("تحديد الكل كمقروء"),
    "meeting_delivery": MessageLookupByLibrary.simpleMessage(
      "يتم اللقاء بين الطرفين لتسليم المنتج",
    ),
    "mentionAreaSize": MessageLookupByLibrary.simpleMessage(
      "اذكر تفاصيل مثل المساحة",
    ),
    "messageSentSuccessfully": MessageLookupByLibrary.simpleMessage(
      "تم إرسال الرسالة بنجاح",
    ),
    "minutesUnit": MessageLookupByLibrary.simpleMessage("د"),
    "missedCallTitle": MessageLookupByLibrary.simpleMessage("مكالمة فائتة"),
    "modernKitchen": MessageLookupByLibrary.simpleMessage("مطبخ حديث"),
    "month": MessageLookupByLibrary.simpleMessage("شهر"),
    "more": MessageLookupByLibrary.simpleMessage("المزيد"),
    "moreOptions": MessageLookupByLibrary.simpleMessage("خيارات أخرى"),
    "muteAudio": MessageLookupByLibrary.simpleMessage("كتم الصوت"),
    "myAds": MessageLookupByLibrary.simpleMessage("إعلاناتي"),
    "name": MessageLookupByLibrary.simpleMessage("الاسم"),
    "newAds": MessageLookupByLibrary.simpleMessage("الإعلانات الحديثة"),
    "newNotification": MessageLookupByLibrary.simpleMessage("إشعار جديد"),
    "newPassword": MessageLookupByLibrary.simpleMessage("كلمة المرور الجديدة"),
    "newPasswordConfirmation": MessageLookupByLibrary.simpleMessage(
      "تأكيد كلمة المرور الجديدة",
    ),
    "new_password": MessageLookupByLibrary.simpleMessage(
      "ادخل كلمة المرور الجديدة",
    ),
    "next": MessageLookupByLibrary.simpleMessage("التالي"),
    "no": MessageLookupByLibrary.simpleMessage("لا"),
    "noBioAvailable": MessageLookupByLibrary.simpleMessage(
      "لا يوجد نبذة لهذا المستخدم",
    ),
    "noBlockedUsers": MessageLookupByLibrary.simpleMessage("لم تحظر أي مستخدم"),
    "noCallsYet": MessageLookupByLibrary.simpleMessage("لا توجد مكالمات بعد"),
    "noMessagesYetStartConversation": MessageLookupByLibrary.simpleMessage(
      "لا توجد رسائل بعد، ابدأ المحادثة",
    ),
    "noPlansAvailable": MessageLookupByLibrary.simpleMessage(
      "لا توجد باقات متاحة",
    ),
    "noReviews": MessageLookupByLibrary.simpleMessage("لا توجد مراجعات"),
    "noScheduledCallsYet": MessageLookupByLibrary.simpleMessage(
      "لا توجد مكالمات مجدولة حالياً",
    ),
    "noSearchResults": MessageLookupByLibrary.simpleMessage("لا توجد نتائج"),
    "noUnitsFound": MessageLookupByLibrary.simpleMessage(
      "لم يتم العثور على وحدات",
    ),
    "noUsersFound": MessageLookupByLibrary.simpleMessage("لا توجد مستخدمين"),
    "no_account": MessageLookupByLibrary.simpleMessage(
      "ليس لدي حساب, انشاء حساب جديد",
    ),
    "noiseReductionFeatures": MessageLookupByLibrary.simpleMessage(
      "ميزات تقليل الضوضاء",
    ),
    "normalAd": MessageLookupByLibrary.simpleMessage("إعلان عادي"),
    "notAvailable": MessageLookupByLibrary.simpleMessage("غير متوفر"),
    "notes": MessageLookupByLibrary.simpleMessage("ملاحظات"),
    "notificationPermissionTitle": MessageLookupByLibrary.simpleMessage(
      "السماح بإشعارات المكالمات",
    ),
    "notifications": MessageLookupByLibrary.simpleMessage("الاشعارات"),
    "officeAddress": MessageLookupByLibrary.simpleMessage(
      "عنوان الشركة العقارية",
    ),
    "officeName": MessageLookupByLibrary.simpleMessage("اسم الشركة العقارية"),
    "oldPassword": MessageLookupByLibrary.simpleMessage("كلمة المرور القديمة"),
    "on_site_service": MessageLookupByLibrary.simpleMessage("خدمات في موقعك"),
    "onboardingHeadline": MessageLookupByLibrary.simpleMessage(
      "كل مكالمة بهدف،\nوكل دقيقة بقيمة.",
    ),
    "onboardingSubtitle": MessageLookupByLibrary.simpleMessage(
      "حدّد سبب الاتصال ومدته، وابدأ حديثك بوضوح.",
    ),
    "openEndedCall": MessageLookupByLibrary.simpleMessage("مفتوحة"),
    "order_accepted": MessageLookupByLibrary.simpleMessage(
      "تم قبول توصيل الطلب",
    ),
    "order_code": MessageLookupByLibrary.simpleMessage("رقم الطلب"),
    "order_delivered": MessageLookupByLibrary.simpleMessage("تم توصيل الطلب"),
    "order_details": MessageLookupByLibrary.simpleMessage("تفاصيل الطلب"),
    "order_pending": MessageLookupByLibrary.simpleMessage("جاري تجهيز الطلب"),
    "order_ready": MessageLookupByLibrary.simpleMessage("طلبك جاهز للتوصيل"),
    "orders": MessageLookupByLibrary.simpleMessage("الطلبات"),
    "others": MessageLookupByLibrary.simpleMessage("أخرى"),
    "otpIsSendTo": m16,
    "otpMustBe6Digits": MessageLookupByLibrary.simpleMessage(
      "عليك ادخال 6 أرقام",
    ),
    "otpResentSuccessfully": MessageLookupByLibrary.simpleMessage(
      "تم ارسال الكود مرة أخري",
    ),
    "otp_enter": MessageLookupByLibrary.simpleMessage("ادخل رمز التحقق"),
    "outdoorSeating": MessageLookupByLibrary.simpleMessage("منطقة جلوس خارجية"),
    "packages": MessageLookupByLibrary.simpleMessage("الباقات"),
    "parking": MessageLookupByLibrary.simpleMessage(
      "موقف سيارات (مرآب، ممر خاص، مغطى)",
    ),
    "parkingLot": MessageLookupByLibrary.simpleMessage("موقف سيارات"),
    "password": MessageLookupByLibrary.simpleMessage("كلمة المرور"),
    "passwordConfirmation": MessageLookupByLibrary.simpleMessage(
      "تأكيد كلمة المرور",
    ),
    "passwordMustBeAtLeast8Characters": MessageLookupByLibrary.simpleMessage(
      "يجب أن تكون كلمة المرور مكونة من 8 أحرف على الأقل",
    ),
    "passwordsDoNotMatch": MessageLookupByLibrary.simpleMessage(
      "كلمات المرور غير متطابقة",
    ),
    "passwordsDoesNotMatch": MessageLookupByLibrary.simpleMessage(
      "كلمة المرور غير متطابقة",
    ),
    "passwordsMatch": MessageLookupByLibrary.simpleMessage(
      "كلمات المرور يتطابقان",
    ),
    "payment_details": MessageLookupByLibrary.simpleMessage("تفاصيل الدفع"),
    "payment_method": MessageLookupByLibrary.simpleMessage("طريقة الدفع"),
    "pending": MessageLookupByLibrary.simpleMessage("قيد المراجعة"),
    "perMonth": MessageLookupByLibrary.simpleMessage("شهريًا"),
    "personalAccount": MessageLookupByLibrary.simpleMessage("الحساب شخصي"),
    "personal_details": MessageLookupByLibrary.simpleMessage(
      "التفاصيل الشخصية",
    ),
    "personal_info": MessageLookupByLibrary.simpleMessage("البيانات الشخصية"),
    "petFriendlyFeatures": MessageLookupByLibrary.simpleMessage(
      "ميزات مناسبة للحيوانات الأليفة",
    ),
    "phone": MessageLookupByLibrary.simpleMessage("الرقم"),
    "phoneInvalid": MessageLookupByLibrary.simpleMessage(
      "يرجى إدخال رقم جوال صحيح",
    ),
    "phoneInvalidExample": m17,
    "phoneNumber": MessageLookupByLibrary.simpleMessage("رقم الجوال"),
    "phoneNumberAlreadyRegistered": MessageLookupByLibrary.simpleMessage(
      "رقم الجوال مسجل بالفعل",
    ),
    "phoneRequired": MessageLookupByLibrary.simpleMessage(
      "يرجى إدخال رقم الجوال",
    ),
    "photoGallery": MessageLookupByLibrary.simpleMessage("معرض الصور"),
    "pinIsIncorrect": MessageLookupByLibrary.simpleMessage("الرمز غير صحيح"),
    "pinterest": MessageLookupByLibrary.simpleMessage("بينترست"),
    "playground": MessageLookupByLibrary.simpleMessage("ملعب"),
    "pleaseAcceptTheTermsAndConditions": MessageLookupByLibrary.simpleMessage(
      "الرجاء قبول الشروط والأحكام",
    ),
    "pleaseConfirmYourNewPassword": MessageLookupByLibrary.simpleMessage(
      "يرجى تأكيد كلمة المرور الجديدة",
    ),
    "pleaseConfirmYourPassword": MessageLookupByLibrary.simpleMessage(
      "يرجى تأكيد كلمة المرور",
    ),
    "pleaseEnterAValidEmail": MessageLookupByLibrary.simpleMessage(
      "يرجى إدخال بريد إلكتروني صالح",
    ),
    "pleaseEnterAValidPassword": MessageLookupByLibrary.simpleMessage(
      "الرجاء ادخال كلمة مرور صحيحة",
    ),
    "pleaseEnterAValidPhoneNumber": MessageLookupByLibrary.simpleMessage(
      "يرجى إدخال رقم هاتف صالح",
    ),
    "pleaseEnterOtp": MessageLookupByLibrary.simpleMessage(
      "من فضلك ادخل الكود",
    ),
    "pleaseEnterTheActivationCode": MessageLookupByLibrary.simpleMessage(
      "يرجى إدخال رمز التفعيل",
    ),
    "pleaseEnterYourConfirmPassword": MessageLookupByLibrary.simpleMessage(
      "الرجاء ادخال تاكيد كلمة المرور",
    ),
    "pleaseEnterYourEmail": MessageLookupByLibrary.simpleMessage(
      "يرجى إدخال بريدك الإلكتروني",
    ),
    "pleaseEnterYourFirstName": MessageLookupByLibrary.simpleMessage(
      "يرجى إدخال اسمك الأول",
    ),
    "pleaseEnterYourLastName": MessageLookupByLibrary.simpleMessage(
      "يرجى إدخال اسم الاخير",
    ),
    "pleaseEnterYourName": MessageLookupByLibrary.simpleMessage(
      "الرجاء ادخال الاسم",
    ),
    "pleaseEnterYourNewPassword": MessageLookupByLibrary.simpleMessage(
      "يرجى إدخال كلمة المرور الجديدة",
    ),
    "pleaseEnterYourOldPassword": MessageLookupByLibrary.simpleMessage(
      "الرجاء ادخال كلمة المرور القديمة",
    ),
    "pleaseEnterYourPassword": MessageLookupByLibrary.simpleMessage(
      "يرجى إدخال كلمة المرور الخاصة بك",
    ),
    "pleaseEnterYourPhoneNumber": MessageLookupByLibrary.simpleMessage(
      "يرجى إدخال رقم هاتفك",
    ),
    "pleaseFillAllFields": MessageLookupByLibrary.simpleMessage(
      "من فضلك ادخل كل البيانات المطلوبة",
    ),
    "pleaseSelectAnImage": MessageLookupByLibrary.simpleMessage(
      "يرجي اختيار صورة اولا",
    ),
    "pleaseSelectSection": MessageLookupByLibrary.simpleMessage(
      "يرجى اختيار القسم",
    ),
    "previous_orders": MessageLookupByLibrary.simpleMessage("الطلبات السابقه"),
    "price": MessageLookupByLibrary.simpleMessage("السعر"),
    "priceMustBeAdded": MessageLookupByLibrary.simpleMessage("يجب إضافة السعر"),
    "pricePerMonth": m18,
    "privacyAndCondition": MessageLookupByLibrary.simpleMessage(
      "سياساتنا وشروطنا",
    ),
    "privacyPolicyLink": MessageLookupByLibrary.simpleMessage("سياسة الخصوصية"),
    "privacy_policy": MessageLookupByLibrary.simpleMessage("سياسة الخصوصية"),
    "privacy_policy_description": MessageLookupByLibrary.simpleMessage(
      "في \"تاسكورا بروفايدر\"، نحترم خصوصيتك ونسعى لحماية جميع بياناتك الشخصية. يتم جمع البيانات الضرورية فقط لتقديم وتحسين تجربة الاستخدام، مثل الاسم، رقم الهاتف، والموقع. لا تتم مشاركة معلوماتك مع أي طرف ثالث خارج نطاق تقديم الخدمة، ويتم تخزينها باستخدام أنظمة أمان متقدمة. باستخدامك للتطبيق، فإنك توافق على سياسة الخصوصية هذه، ونلتزم بإشعارك بأي تغييرات مستقبلية على السياسات.",
    ),
    "privateBeachAccess": MessageLookupByLibrary.simpleMessage(
      "وصول خاص إلى الشاطئ",
    ),
    "privateChatDescription": MessageLookupByLibrary.simpleMessage("شات خاص"),
    "profile": MessageLookupByLibrary.simpleMessage("الملف الشخصي"),
    "profileMessage": MessageLookupByLibrary.simpleMessage("رسالة"),
    "profileRecentCalls": MessageLookupByLibrary.simpleMessage("آخر المكالمات"),
    "profileUpdatedSuccessfully": MessageLookupByLibrary.simpleMessage(
      "تم تحديث الملف الشخصي بنجاح",
    ),
    "propertyDescription": MessageLookupByLibrary.simpleMessage("وصف العقار"),
    "propertyDescriptionMustBeAdded": MessageLookupByLibrary.simpleMessage(
      "يجب إضافة وصف العقار",
    ),
    "propertyDetails": MessageLookupByLibrary.simpleMessage("تفاصيل العقار"),
    "propertyImages": MessageLookupByLibrary.simpleMessage("صور العقار"),
    "propertyImagesMustBeAdded": MessageLookupByLibrary.simpleMessage(
      "يجب إضافة صور العقار",
    ),
    "propertyType": MessageLookupByLibrary.simpleMessage("نوع العقار"),
    "proximityToHospitals": MessageLookupByLibrary.simpleMessage(
      "القرب من المستشفيات",
    ),
    "proximityToParks": MessageLookupByLibrary.simpleMessage(
      "القرب من الحدائق",
    ),
    "proximityToPublicTransport": MessageLookupByLibrary.simpleMessage(
      "القرب من وسائل النقل العام",
    ),
    "proximityToSchools": MessageLookupByLibrary.simpleMessage(
      "القرب من المدارس",
    ),
    "proximityToShoppingCenters": MessageLookupByLibrary.simpleMessage(
      "القرب من مراكز التسوق",
    ),
    "publicAuctions": MessageLookupByLibrary.simpleMessage("المزادات العلنية"),
    "quantity": MessageLookupByLibrary.simpleMessage("الكمية"),
    "quickConnection": MessageLookupByLibrary.simpleMessage("اتصال سريع"),
    "quickLogin": MessageLookupByLibrary.simpleMessage("تسجيل دخول سريع"),
    "rating": m19,
    "ratings": MessageLookupByLibrary.simpleMessage("تقييمات"),
    "readyToExplore": MessageLookupByLibrary.simpleMessage(
      "هل أنت مستعد للاستكشاف؟",
    ),
    "realEstateOffices": MessageLookupByLibrary.simpleMessage("مكاتب عقارية"),
    "realEstates": MessageLookupByLibrary.simpleMessage("العقارات"),
    "realStateOffices": MessageLookupByLibrary.simpleMessage(
      "المكاتب العقارية",
    ),
    "reasonForCall": MessageLookupByLibrary.simpleMessage("سبب الاتصال"),
    "receiverLabel": MessageLookupByLibrary.simpleMessage("المستقبل"),
    "receptionArea": MessageLookupByLibrary.simpleMessage("منطقة استقبال"),
    "recordVoice": MessageLookupByLibrary.simpleMessage("تسجيل صوتي"),
    "recyclingServices": MessageLookupByLibrary.simpleMessage(
      "خدمات إعادة التدوير",
    ),
    "region": MessageLookupByLibrary.simpleMessage("المنطقة"),
    "register": MessageLookupByLibrary.simpleMessage("تسجيل"),
    "registerAsOffice": MessageLookupByLibrary.simpleMessage("شركة عقارية"),
    "registerAsUser": MessageLookupByLibrary.simpleMessage("مستخدم"),
    "registrationByPhoneNumber": MessageLookupByLibrary.simpleMessage(
      "التسجيل باستخدام رقم الجوال",
    ),
    "registrationSuccessful": MessageLookupByLibrary.simpleMessage(
      "تم التسجيل بنجاح",
    ),
    "reject": MessageLookupByLibrary.simpleMessage("رفض"),
    "rejected": MessageLookupByLibrary.simpleMessage("مرفوض"),
    "rememberMe": MessageLookupByLibrary.simpleMessage("تذكرني"),
    "remember_me": MessageLookupByLibrary.simpleMessage("تذكرني"),
    "rent": MessageLookupByLibrary.simpleMessage("إيجار"),
    "rentalPrice": MessageLookupByLibrary.simpleMessage("سعر الإيجار"),
    "reportAlsoBlock": MessageLookupByLibrary.simpleMessage(
      "حظر هذا المستخدم أيضًا",
    ),
    "reportDetailsHint": MessageLookupByLibrary.simpleMessage(
      "أضف تفاصيل (اختياري)",
    ),
    "reportMessage": MessageLookupByLibrary.simpleMessage("الإبلاغ عن الرسالة"),
    "reportReasonHarassment": MessageLookupByLibrary.simpleMessage(
      "تحرش أو تنمر",
    ),
    "reportReasonImpersonation": MessageLookupByLibrary.simpleMessage(
      "انتحال شخصية أو حساب مزيف",
    ),
    "reportReasonInappropriate": MessageLookupByLibrary.simpleMessage(
      "محتوى غير لائق أو مسيء",
    ),
    "reportReasonOther": MessageLookupByLibrary.simpleMessage("سبب آخر"),
    "reportReasonSpam": MessageLookupByLibrary.simpleMessage("رسائل مزعجة"),
    "reportSent": MessageLookupByLibrary.simpleMessage(
      "شكرًا. سيراجع فريقنا بلاغك.",
    ),
    "reportSubmit": MessageLookupByLibrary.simpleMessage("إرسال البلاغ"),
    "reportSubtitle": MessageLookupByLibrary.simpleMessage(
      "أخبرنا بالمشكلة. يراجع فريقنا كل بلاغ خلال ٢٤ ساعة.",
    ),
    "reportUser": MessageLookupByLibrary.simpleMessage("الإبلاغ عن المستخدم"),
    "request": MessageLookupByLibrary.simpleMessage("طلب"),
    "requestSchedule": MessageLookupByLibrary.simpleMessage("جدوله الطلب"),
    "request_details": MessageLookupByLibrary.simpleMessage("تفاصيل الطلب"),
    "requests": MessageLookupByLibrary.simpleMessage("الطلبات"),
    "resend": MessageLookupByLibrary.simpleMessage("اعادة الارسال؟"),
    "resendOtp": MessageLookupByLibrary.simpleMessage("اعادة الارسال؟"),
    "reset_password": MessageLookupByLibrary.simpleMessage(
      "تعيين كلمة مرور جديدة",
    ),
    "restrooms": MessageLookupByLibrary.simpleMessage("دورات مياه"),
    "retryLabel": MessageLookupByLibrary.simpleMessage("إعادة المحاولة"),
    "rooftopDeck": MessageLookupByLibrary.simpleMessage("سطح علوي"),
    "saled": MessageLookupByLibrary.simpleMessage("تم البيع"),
    "saunaSteamRoom": MessageLookupByLibrary.simpleMessage("ساونا / غرفة بخار"),
    "save": MessageLookupByLibrary.simpleMessage("حفظ"),
    "scheduleAgain": MessageLookupByLibrary.simpleMessage("جدولة مرة أخرى"),
    "scheduleCall": MessageLookupByLibrary.simpleMessage("جدولة مكالمة"),
    "scheduleCallType": MessageLookupByLibrary.simpleMessage("نوع الاتصال"),
    "scheduleConfirmDuration": MessageLookupByLibrary.simpleMessage(
      "تأكيد المدة",
    ),
    "scheduleConfirmReason": MessageLookupByLibrary.simpleMessage(
      "تأكيد السبب",
    ),
    "scheduleCustomDurationSubtitle": MessageLookupByLibrary.simpleMessage(
      "حدد مدة المكالمة بالدقائق",
    ),
    "scheduleCustomDurationTitle": MessageLookupByLibrary.simpleMessage(
      "مدة مخصصة",
    ),
    "scheduleDateTime": MessageLookupByLibrary.simpleMessage("موعد المكالمة"),
    "scheduleDetails": MessageLookupByLibrary.simpleMessage("التفاصيل"),
    "scheduleMinutes": MessageLookupByLibrary.simpleMessage("دقائق"),
    "scheduleNewCall": MessageLookupByLibrary.simpleMessage(
      "جدولة مكالمة جديدة",
    ),
    "scheduleOpenDuration": MessageLookupByLibrary.simpleMessage("مدة مفتوحة"),
    "scheduleOpenDurationHint": MessageLookupByLibrary.simpleMessage(
      "بدون حد زمني — تحدّث قدر ما تحتاج",
    ),
    "schedulePickDate": MessageLookupByLibrary.simpleMessage("اختر التاريخ"),
    "schedulePickTime": MessageLookupByLibrary.simpleMessage("اختر الوقت"),
    "scheduleReasonHint": MessageLookupByLibrary.simpleMessage(
      "اكتب سبب الاتصال",
    ),
    "scheduleReasonShownBeforeAnswer": MessageLookupByLibrary.simpleMessage(
      "يظهر السبب للشخص قبل الرد",
    ),
    "scheduleSaveReason": MessageLookupByLibrary.simpleMessage("حفظ السبب"),
    "scheduleShort": MessageLookupByLibrary.simpleMessage("جدولة"),
    "scheduleTimeInPast": MessageLookupByLibrary.simpleMessage(
      "يرجى اختيار موعد في المستقبل",
    ),
    "scheduleVoice": MessageLookupByLibrary.simpleMessage("صوتي"),
    "scheduleWriteAnotherReason": MessageLookupByLibrary.simpleMessage(
      "اكتب سببًا آخر",
    ),
    "scheduleWriteReasonTitle": MessageLookupByLibrary.simpleMessage(
      "اكتب سبب الاتصال",
    ),
    "schedule_order": MessageLookupByLibrary.simpleMessage("جدولة الطلب"),
    "scheduledCalls": MessageLookupByLibrary.simpleMessage(
      "المكالمات المجدولة",
    ),
    "scheduling": MessageLookupByLibrary.simpleMessage("الجدولة"),
    "scrollForMore": MessageLookupByLibrary.simpleMessage("اسحب للمزيد"),
    "search": MessageLookupByLibrary.simpleMessage("بحث"),
    "searchCountry": MessageLookupByLibrary.simpleMessage(
      "ابحث عن دولة أو رمز",
    ),
    "searchFor": MessageLookupByLibrary.simpleMessage("بحث عن اسم أو رقم"),
    "searchNow": MessageLookupByLibrary.simpleMessage("ابحث الآن"),
    "searchUsersHint": MessageLookupByLibrary.simpleMessage(
      "ابحث عن مستخدم بالاسم أو الهاتف...",
    ),
    "search_location": MessageLookupByLibrary.simpleMessage("بحث"),
    "second_step": MessageLookupByLibrary.simpleMessage("خطوه 2"),
    "seconds": MessageLookupByLibrary.simpleMessage("ثواني"),
    "secondsUnit": MessageLookupByLibrary.simpleMessage("ث"),
    "section": MessageLookupByLibrary.simpleMessage("القسم"),
    "secure_payment": MessageLookupByLibrary.simpleMessage("الدفع الامن"),
    "security24_7": MessageLookupByLibrary.simpleMessage("أمن 24/7"),
    "securityServices": MessageLookupByLibrary.simpleMessage("خدمات أمنية"),
    "securitySystem": MessageLookupByLibrary.simpleMessage("نظام أمني"),
    "selectAdType": MessageLookupByLibrary.simpleMessage("اختار نوع الاعلان"),
    "selectArea": MessageLookupByLibrary.simpleMessage("تحديد المنطقة"),
    "selectCountry": MessageLookupByLibrary.simpleMessage("اختر الدولة"),
    "selectDetailsAccurately": MessageLookupByLibrary.simpleMessage(
      "حدد المنطقة والغرض والنوع والنوع بشكل دقيق",
    ),
    "selectTheTypeOfAdYouWantToAdd": MessageLookupByLibrary.simpleMessage(
      "حدد نوع الإعلان الذي تريد إضافته",
    ),
    "selectType": MessageLookupByLibrary.simpleMessage("اختار النوع"),
    "select_location": MessageLookupByLibrary.simpleMessage("تحديد الموقع"),
    "selectedLocation": MessageLookupByLibrary.simpleMessage("الموقع المحدد"),
    "sell": MessageLookupByLibrary.simpleMessage("بيع"),
    "seller_phone": MessageLookupByLibrary.simpleMessage("جوال البائع"),
    "send": MessageLookupByLibrary.simpleMessage("ارسال"),
    "sendInvitation": MessageLookupByLibrary.simpleMessage("إرسال دعوة"),
    "serviceFee": MessageLookupByLibrary.simpleMessage("رسوم الخدمة"),
    "service_advantages": MessageLookupByLibrary.simpleMessage("مزايا الخدمة"),
    "service_description": MessageLookupByLibrary.simpleMessage(
      "مع كارك، ما عاد تحتاج تشيل هم الإطارات! نوفر لك خدمة تغيير الإطارات وضبط الميزان وترصيص العجلات بجودة عالية وسرعة تنفيذ، سواء في المركز أو في موقعك. تقدر تختار من أفضل الماركات، وفرقنا الفنية تضمن لك تركيب آمن وأداء مثالي لسيارتك، عشان تمشي وانت مطمّن.",
    ),
    "service_details": MessageLookupByLibrary.simpleMessage("تفاصيل الخدمة"),
    "service_features": MessageLookupByLibrary.simpleMessage("مزايا الخدمة"),
    "service_fee": MessageLookupByLibrary.simpleMessage("رسوم الخدمة"),
    "service_price": MessageLookupByLibrary.simpleMessage("سعر الخدمة"),
    "service_review": MessageLookupByLibrary.simpleMessage("تقييم الخدمة"),
    "services": MessageLookupByLibrary.simpleMessage("الخدمات"),
    "sessionExpiredMessage": MessageLookupByLibrary.simpleMessage(
      "انتهت صلاحية جلستك. يرجى تسجيل الدخول مرة أخرى للمتابعة.",
    ),
    "sessionExpiredTitle": MessageLookupByLibrary.simpleMessage("انتهت الجلسة"),
    "sessionInformation": MessageLookupByLibrary.simpleMessage(
      "معلومات الجلسة",
    ),
    "settings": MessageLookupByLibrary.simpleMessage("الإعدادات"),
    "sewageSystem": MessageLookupByLibrary.simpleMessage("نظام الصرف الصحي"),
    "share": MessageLookupByLibrary.simpleMessage("مشاركة"),
    "shareLink": m20,
    "sharedGym": MessageLookupByLibrary.simpleMessage("صالة رياضية مشتركة"),
    "sharedPool": MessageLookupByLibrary.simpleMessage("مسبح مشترك"),
    "skip": MessageLookupByLibrary.simpleMessage("تخطى"),
    "smartHomeFeatures": MessageLookupByLibrary.simpleMessage(
      "ميزات المنزل الذكي",
    ),
    "snapchat": MessageLookupByLibrary.simpleMessage("سناب شات"),
    "socialMediaLinks": MessageLookupByLibrary.simpleMessage(
      "روابط وسائل التواصل الاجتماعي",
    ),
    "solarPower": MessageLookupByLibrary.simpleMessage("الطاقة الشمسية"),
    "sold": MessageLookupByLibrary.simpleMessage("مباع"),
    "somethingWentWrong": MessageLookupByLibrary.simpleMessage("حدث خطأ ما"),
    "spare_parts": MessageLookupByLibrary.simpleMessage("قطع الغيار"),
    "start": MessageLookupByLibrary.simpleMessage("ابدأ"),
    "startCall": MessageLookupByLibrary.simpleMessage("بدء الاتصال"),
    "startTime": MessageLookupByLibrary.simpleMessage("وقت البدء"),
    "startYourJourney": MessageLookupByLibrary.simpleMessage(
      "ابدأ رحلتك للتواصل بلا حدود – انضم \nالآن وكن أقرب لمن يهمك",
    ),
    "start_date": MessageLookupByLibrary.simpleMessage("بدايه التاريخ"),
    "start_time": MessageLookupByLibrary.simpleMessage("بدايه الوقت"),
    "status": MessageLookupByLibrary.simpleMessage("الحالة"),
    "statusLabel": MessageLookupByLibrary.simpleMessage("الحالة"),
    "stc_pay": MessageLookupByLibrary.simpleMessage("دفع stc"),
    "step1": MessageLookupByLibrary.simpleMessage(
      "الخطوة 1 - اتمام عملية الحجز",
    ),
    "step2": MessageLookupByLibrary.simpleMessage("الخطوة 2 - تحديد الموقع"),
    "step3": MessageLookupByLibrary.simpleMessage("الخطوة 3 - مراجعة البيانات"),
    "storageSpace": MessageLookupByLibrary.simpleMessage("مساحة تخزين"),
    "store": MessageLookupByLibrary.simpleMessage("المتجر"),
    "sub_total": MessageLookupByLibrary.simpleMessage("المجموع الفرعي"),
    "subject": MessageLookupByLibrary.simpleMessage("الموضوع"),
    "submit": MessageLookupByLibrary.simpleMessage("ارسال"),
    "submitReview": MessageLookupByLibrary.simpleMessage("إرسال التقييم"),
    "subscribeNow": MessageLookupByLibrary.simpleMessage("اشترك الآن"),
    "subscribeSuccess": MessageLookupByLibrary.simpleMessage(
      "تم الاشتراك بنجاح",
    ),
    "subtotal": MessageLookupByLibrary.simpleMessage("المجموع الفرعي"),
    "success": MessageLookupByLibrary.simpleMessage("نجاح"),
    "support": MessageLookupByLibrary.simpleMessage("الدعم الفني"),
    "swimmingPool": MessageLookupByLibrary.simpleMessage("مسبح"),
    "switchCameraTooltip": MessageLookupByLibrary.simpleMessage(
      "تبديل الكاميرا",
    ),
    "takePhoto": MessageLookupByLibrary.simpleMessage("التقاط صورة"),
    "technical_support": MessageLookupByLibrary.simpleMessage("الدعم الفني"),
    "technician_services": MessageLookupByLibrary.simpleMessage("خدمات الفني"),
    "tennisBasketballCourt": MessageLookupByLibrary.simpleMessage(
      "ملعب تنس / كرة سلة",
    ),
    "termsAgreePrefix": MessageLookupByLibrary.simpleMessage("أوافق على"),
    "termsAnd": MessageLookupByLibrary.simpleMessage("و"),
    "termsMustAccept": MessageLookupByLibrary.simpleMessage(
      "يرجى الموافقة على شروط الاستخدام للمتابعة",
    ),
    "termsOfAddition": MessageLookupByLibrary.simpleMessage("شروط الإضافة"),
    "termsOfUseEulaSection": MessageLookupByLibrary.simpleMessage(
      "شروط الاستخدام (اتفاقية المستخدم) وإرشادات المحتوى",
    ),
    "termsOfUseLink": MessageLookupByLibrary.simpleMessage("شروط الاستخدام"),
    "termsZeroTolerance": MessageLookupByLibrary.simpleMessage(
      "لا نتسامح مع أي محتوى أو مستخدمين مسيئين.",
    ),
    "termsZeroToleranceRule": MessageLookupByLibrary.simpleMessage(
      "١. سياسة عدم التسامح: يُحظر تمامًا نشر أي محتوى مسيء أو عنيف أو احتيالي أو إباحي أو يحث على الكراهية أو التحرش. سيتم إيقاف وحظر أي حساب مخالف فورًا وبشكل نهائي.\n\n٢. مراجعة البلاغات: يراجع فريق الإشراف لدينا جميع البلاغات خلال ٢٤ ساعة كحد أقصى، ويتم اتخاذ الإجراءات وحذف المحتوى المخالف على الفور.\n\n٣. الإبلاغ والحظر: يمكنك الإبلاغ عن أي رسالة أو مستخدم مباشرة من المحادثة أو الملف الشخصي، كما يمكنك حظر أي مستخدم لمنع أي تواصل معه.\n\n٤. حذف الحساب: يحق لك في أي وقت حذف حسابك وجميع بياناتك نهائيًا عبر الإعدادات ← حذف الحساب.",
    ),
    "terms_and_conditions": MessageLookupByLibrary.simpleMessage(
      "الشروط والاحكام",
    ),
    "terms_of_use": MessageLookupByLibrary.simpleMessage("شروط الاستخدام"),
    "thank_you": MessageLookupByLibrary.simpleMessage("شكرا لوقتكم"),
    "thanks_for_time": MessageLookupByLibrary.simpleMessage("شكرا لوقتكم"),
    "third_step": MessageLookupByLibrary.simpleMessage("خطوه 3"),
    "tiktok": MessageLookupByLibrary.simpleMessage("تيك توك"),
    "time": MessageLookupByLibrary.simpleMessage("الوقت"),
    "timeAgo": m21,
    "timeAgoDay": m22,
    "timeAgoHour": m23,
    "timeAgoMinute": m24,
    "tires_and_wheels": MessageLookupByLibrary.simpleMessage(
      "الإطارات والعجلات",
    ),
    "tires_wheels": MessageLookupByLibrary.simpleMessage("الإطارات والعجلات"),
    "total": MessageLookupByLibrary.simpleMessage("اجمالى"),
    "totalCost": MessageLookupByLibrary.simpleMessage("التكلفة الإجمالية"),
    "totalVat": MessageLookupByLibrary.simpleMessage("الإجمالي (ض.ق.م)"),
    "total_cost": MessageLookupByLibrary.simpleMessage("اجمالي التكلفة"),
    "total_service_cost": MessageLookupByLibrary.simpleMessage(
      "اجمال تكلفة الخدمة",
    ),
    "total_service_cost_with_vat": MessageLookupByLibrary.simpleMessage(
      "الإجمالي (شامل ضريبة القيمة المضافة)",
    ),
    "track_order": MessageLookupByLibrary.simpleMessage("تتبع الطلب"),
    "trade": MessageLookupByLibrary.simpleMessage("تبادل"),
    "trashCollection": MessageLookupByLibrary.simpleMessage("جمع النفايات"),
    "tryAgain": MessageLookupByLibrary.simpleMessage("حاول مرة أخرى"),
    "turnOffCamera": MessageLookupByLibrary.simpleMessage("إيقاف الكاميرا"),
    "turnOffSpeaker": MessageLookupByLibrary.simpleMessage("إيقاف مكبر الصوت"),
    "turnOnCamera": MessageLookupByLibrary.simpleMessage("تشغيل الكاميرا"),
    "turnOnSpeaker": MessageLookupByLibrary.simpleMessage("تشغيل مكبر الصوت"),
    "twitter": MessageLookupByLibrary.simpleMessage("تويتر"),
    "typeAMessage": MessageLookupByLibrary.simpleMessage("اكتب رسالة..."),
    "ugcPolicySummary": MessageLookupByLibrary.simpleMessage(
      "تلتزم سناب كولز بسياسة صارمة خالية من أي تسامح مع المحتوى المسيء أو الضار أو التحرش. يتم حظر المستخدمين المخالفين فوراً.",
    ),
    "ugcPolicyTitle": MessageLookupByLibrary.simpleMessage(
      "سياسة المحتوى وعدم التسامح مع الإساءة (إرشادات آبل ١.٢)",
    ),
    "un_known": MessageLookupByLibrary.simpleMessage("غير معروف"),
    "unblockUser": MessageLookupByLibrary.simpleMessage("إلغاء الحظر"),
    "unknownName": MessageLookupByLibrary.simpleMessage("اسم غير معروف"),
    "unknownValue": MessageLookupByLibrary.simpleMessage("غير معروف"),
    "unmuteAudio": MessageLookupByLibrary.simpleMessage("إلغاء كتم الصوت"),
    "unreadNotifications": MessageLookupByLibrary.simpleMessage(
      "إشعارات غير مقروءة",
    ),
    "updateAd": MessageLookupByLibrary.simpleMessage("تحديث الإعلان"),
    "updateProfile": MessageLookupByLibrary.simpleMessage("تحديث البروفايل"),
    "updates": MessageLookupByLibrary.simpleMessage("التحديثات"),
    "used": MessageLookupByLibrary.simpleMessage("مستعمل"),
    "userBlocked": m25,
    "userNamePlaceholder": MessageLookupByLibrary.simpleMessage("اسم المستخدم"),
    "userUnblocked": m26,
    "very_good": MessageLookupByLibrary.simpleMessage("جيد جدا"),
    "video": MessageLookupByLibrary.simpleMessage("فيديو"),
    "viewAll": MessageLookupByLibrary.simpleMessage("عرض الكل"),
    "voiceCall": MessageLookupByLibrary.simpleMessage("مكالمة صوتية"),
    "waitingForAnswer": MessageLookupByLibrary.simpleMessage("بانتظار الرد"),
    "walkInCloset": MessageLookupByLibrary.simpleMessage("خزانة ملابس واسعة"),
    "walkingJoggingTrails": MessageLookupByLibrary.simpleMessage(
      "مسارات مشي / جري",
    ),
    "warning": MessageLookupByLibrary.simpleMessage("تحذير"),
    "waterEfficientFixtures": MessageLookupByLibrary.simpleMessage(
      "تركيبات موفرة للمياه",
    ),
    "waterSupply": MessageLookupByLibrary.simpleMessage("إمدادات المياه"),
    "welcome": MessageLookupByLibrary.simpleMessage("مرحبا،"),
    "welcomeToCarak": MessageLookupByLibrary.simpleMessage("مرحبًا بك في كارك"),
    "whatsapp": MessageLookupByLibrary.simpleMessage("واتساب"),
    "whatsappChat": MessageLookupByLibrary.simpleMessage("محادثة واتساب"),
    "whatsappMessage": m27,
    "wheelchairAccessibility": MessageLookupByLibrary.simpleMessage(
      "إمكانية الوصول للكراسي المتحركة",
    ),
    "whereIsTheLocation": MessageLookupByLibrary.simpleMessage(
      "أين يقع <a>الموقع</a>؟",
    ),
    "whyDoYouWantToDeleteThisAd": MessageLookupByLibrary.simpleMessage(
      "لماذا تريد حذف هذا الإعلان؟",
    ),
    "writeInSimpleArabic": MessageLookupByLibrary.simpleMessage(
      "يرجى الكتابة بلغة عربية مبسطة وواضحة",
    ),
    "yes": MessageLookupByLibrary.simpleMessage("نعم"),
    "youBlockedThisUser": MessageLookupByLibrary.simpleMessage(
      "لقد حظرت هذا المستخدم. ألغِ الحظر للاتصال أو المراسلة.",
    ),
    "youHaveANewNotification": MessageLookupByLibrary.simpleMessage(
      "لديك إشعار جديد",
    ),
    "youHaveNoNotificationsYet": MessageLookupByLibrary.simpleMessage(
      "ليس لديك أي إشعارات حتى الآن",
    ),
    "yourCarBrokeDown": MessageLookupByLibrary.simpleMessage(
      "سيارتك تعطلت ؟ لاتشيل همها كارك يوصلك",
    ),
    "yourPropertyHasBeenSuccessfullyAdded":
        MessageLookupByLibrary.simpleMessage("تمت إضافة عقارك بنجاح"),
    "youtube": MessageLookupByLibrary.simpleMessage("يوتيوب"),
  };
}
