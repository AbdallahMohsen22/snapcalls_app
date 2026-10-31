// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a sv locale. All the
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
  String get localeName => 'sv';

  static String m0(errCode, err) => "Fel: ${errCode}, ${err}";

  static String m1(errCode) => "Fel ${errCode}";

  static String m2(location) => "${location} från din plats";

  static String m3(name) => "Blockera ${name}?";

  static String m4(duration) => "Samtalet avslutades. Varaktighet: ${duration}";

  static String m5(time) => "${time} kvar";

  static String m6(name) => "Ring ${name}";

  static String m7(planName) =>
      "Är du säker på att du vill prenumerera på abonnemanget ${planName}?";

  static String m8(phoneNumber) => "OTP skickas till <a>${phoneNumber}</a>";

  static String m9(errCode) => "Fel: ${errCode}";

  static String m10(count) => "Aktiva medlemmar: ${count}";

  static String m11(count) => "${count} medlemmar";

  static String m12(name) => "Ägare: ${name}";

  static String m13(userName) => "Hej\n<a>${userName}</a>";

  static String m14(name) => "${name} ringer dig";

  static String m15(name, link) =>
      "Hej ${name}! Jag använder Snap Calls för att chatta och ringa - gå med mig här: ${link}";

  static String m16(phoneNumber) => "OTP skickas till <a>${phoneNumber}</a>";

  static String m17(example) =>
      "Ogiltigt telefonnummer för detta land. Exempel: ${example}";

  static String m18(price) => "${price} <a>/Månad</a>";

  static String m19(ratingCount) => "${ratingCount} Betyg";

  static String m20(productId) =>
      "kolla in denna annons https://akark.coddiv.com/product/${productId}";

  static String m21(count) =>
      "${Intl.plural(count, zero: 'just nu', one: '1 sekund sedan', other: '${count} sekunder sedan')}";

  static String m22(count) =>
      "${Intl.plural(count, one: '1 dag sedan', other: '${count} dagar sedan')}";

  static String m23(count) =>
      "${Intl.plural(count, one: '1 timme sedan', other: '${count} timmar sedan')}";

  static String m24(count) =>
      "${Intl.plural(count, one: '1 minut sedan', other: '${count} minuter sedan')}";

  static String m25(name) => "${name} har blockerats";

  static String m26(name) => "${name} har avblockerats";

  static String m27(description, price, id) =>
      "Hej, jag är intresserad av din fastighet *${description}* listad för *${price} IQD*. Kan du ge mer detaljer? \nhttps://akark.coddiv.com/product/${id}";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "A_fee_of_SAR_will_be_deducted_from_your_card":
        MessageLookupByLibrary.simpleMessage(
          "En avgift på SAR 3,67 kommer att dras från ditt kort för att verifiera det. Beloppet återbetalas omedelbart.",
        ),
    "ErrorHandler_badGateway": MessageLookupByLibrary.simpleMessage(
      "Ogiltiga data, försök igen",
    ),
    "ErrorHandler_badRequestError": MessageLookupByLibrary.simpleMessage(
      "felaktig begäran. försök igen senare",
    ),
    "ErrorHandler_cacheError": MessageLookupByLibrary.simpleMessage(
      "cachefel, försök igen senare",
    ),
    "ErrorHandler_conflictError": MessageLookupByLibrary.simpleMessage(
      "konflikt hittades, försök igen senare",
    ),
    "ErrorHandler_connectionError": MessageLookupByLibrary.simpleMessage(
      "Anslutning till servern misslyckades",
    ),
    "ErrorHandler_connectionTimeout": MessageLookupByLibrary.simpleMessage(
      "Anslutningstimeout med servern",
    ),
    "ErrorHandler_connectionToServerFailed":
        MessageLookupByLibrary.simpleMessage(
          "Anslutning till servern misslyckades på grund av internetanslutning",
        ),
    "ErrorHandler_defaultError": MessageLookupByLibrary.simpleMessage(
      "något gick fel, försök igen senare",
    ),
    "ErrorHandler_forbiddenError": MessageLookupByLibrary.simpleMessage(
      "förbjuden begäran. försök igen senare",
    ),
    "ErrorHandler_internalServerError": MessageLookupByLibrary.simpleMessage(
      "något gick fel, försök igen senare",
    ),
    "ErrorHandler_methodNotAllowedError": MessageLookupByLibrary.simpleMessage(
      "Ej stöds, försök igen senare",
    ),
    "ErrorHandler_movedPermanently": MessageLookupByLibrary.simpleMessage(
      "Denna URL är inte längre tillgänglig",
    ),
    "ErrorHandler_multipleChoices": MessageLookupByLibrary.simpleMessage(
      "Välj ett alternativ för att fortsätta",
    ),
    "ErrorHandler_noContent": MessageLookupByLibrary.simpleMessage(
      "framgång utan innehåll",
    ),
    "ErrorHandler_noInternetError": MessageLookupByLibrary.simpleMessage(
      "Kontrollera din internetanslutning",
    ),
    "ErrorHandler_notFoundError": MessageLookupByLibrary.simpleMessage(
      "url hittades inte, försök igen senare",
    ),
    "ErrorHandler_paymentRequired": MessageLookupByLibrary.simpleMessage(
      "Betalning krävs",
    ),
    "ErrorHandler_permanentRedirect": MessageLookupByLibrary.simpleMessage(
      "Permanent omdirigering, metod och kropp kommer inte att ändras",
    ),
    "ErrorHandler_receiveTimeout": MessageLookupByLibrary.simpleMessage(
      "Mottagningstimeout i anslutning med servern",
    ),
    "ErrorHandler_requestError": MessageLookupByLibrary.simpleMessage(
      "Begäran till servern avbröts",
    ),
    "ErrorHandler_sendTimeout": MessageLookupByLibrary.simpleMessage(
      "Sändningstimeout i anslutning med servern",
    ),
    "ErrorHandler_serviceUnavailable": MessageLookupByLibrary.simpleMessage(
      "Servern är under underhåll",
    ),
    "ErrorHandler_somethingWentWrong": MessageLookupByLibrary.simpleMessage(
      "Något gick fel",
    ),
    "ErrorHandler_success": MessageLookupByLibrary.simpleMessage("framgång"),
    "ErrorHandler_timeoutError": MessageLookupByLibrary.simpleMessage(
      "timeout, försök igen senare",
    ),
    "ErrorHandler_tooManyRequests": MessageLookupByLibrary.simpleMessage(
      "För många begäranden. Försök igen senare.",
    ),
    "ErrorHandler_unauthorizedError": MessageLookupByLibrary.simpleMessage(
      "användare obehörig, försök igen senare",
    ),
    "ErrorHandler_unavailableForLegalReasons":
        MessageLookupByLibrary.simpleMessage(
          "Åtkomst till denna resurs nekas av juridiska skäl.",
        ),
    "ErrorHandler_unknownError": MessageLookupByLibrary.simpleMessage(
      "något gick fel, försök igen senare",
    ),
    "ErrorHandler_unknownErrorOccurred": MessageLookupByLibrary.simpleMessage(
      "Okänt fel uppstod",
    ),
    "ErrorHandler_unprocessableContentError":
        MessageLookupByLibrary.simpleMessage(
          "obearbetningsbar data, kontrollera den och försök igen",
        ),
    "ErrorWidgets_errorCode": MessageLookupByLibrary.simpleMessage("Felkod"),
    "ErrorWidgets_errorContext": MessageLookupByLibrary.simpleMessage(
      "Felkontext",
    ),
    "ErrorWidgets_errorOccurred": MessageLookupByLibrary.simpleMessage(
      "Ett fel uppstod!",
    ),
    "ErrorWidgets_errorSummary": MessageLookupByLibrary.simpleMessage(
      "Felöversikt",
    ),
    "ErrorWidgets_exception": MessageLookupByLibrary.simpleMessage("Undantag"),
    "GeneralMessages_error": m0,
    "GeneralMessages_noImageAvailable": MessageLookupByLibrary.simpleMessage(
      "Ingen bild tillgänglig",
    ),
    "GeneralMessages_stateError": m1,
    "New": MessageLookupByLibrary.simpleMessage("Ny"),
    "NoInternetWidget_checkInternetConnection":
        MessageLookupByLibrary.simpleMessage(
          "Något är fel med din anslutning, försök igen om en stund",
        ),
    "NoInternetWidget_noInternetConnection":
        MessageLookupByLibrary.simpleMessage("Ingen internetanslutning"),
    "aboutUs": MessageLookupByLibrary.simpleMessage("Om oss"),
    "about_app": MessageLookupByLibrary.simpleMessage("Om appen"),
    "about_app_description": MessageLookupByLibrary.simpleMessage(
      "\"Taskora Provider\" är en omfattande app som kopplar dig med ett brett utbud av professionella hem- och tekniska tjänsteleverantörer, allt med lätthet och bekvämlighet. Oavsett om du behöver en rörmokare, en apparattekniker, en elektronikexpert eller någon annan tjänst, erbjuder appen ett flexibelt och säkert sätt att boka rätt tjänst vid din önskade tid. Ragha Provider syftar till att förenkla ditt dagliga liv med sitt användarvänliga gränssnitt, transparenta leverantörsbetyg och uppdateringar av orderstatus i realtid.",
    ),
    "accept": MessageLookupByLibrary.simpleMessage("Acceptera"),
    "accountDeleted": MessageLookupByLibrary.simpleMessage(
      "Ditt konto har raderats",
    ),
    "account_settings": MessageLookupByLibrary.simpleMessage(
      "Kontoinställningar",
    ),
    "ad": MessageLookupByLibrary.simpleMessage("annons"),
    "adDescription": MessageLookupByLibrary.simpleMessage("Annonstbeskrivning"),
    "adTitle": MessageLookupByLibrary.simpleMessage("Annonstitel"),
    "addAnAd": MessageLookupByLibrary.simpleMessage("Lägg till en annons"),
    "addImages": MessageLookupByLibrary.simpleMessage("Lägg till bild(er)"),
    "addMore": MessageLookupByLibrary.simpleMessage("Lägg till mer"),
    "addNewCategory": MessageLookupByLibrary.simpleMessage(
      "Lägg till ny kategori",
    ),
    "addPhotosOfYourProperty": MessageLookupByLibrary.simpleMessage(
      "Lägg till <a>foton</a> av din fastighet",
    ),
    "addToContacts": MessageLookupByLibrary.simpleMessage(
      "Lägg till i dina kontakter",
    ),
    "addYourReview": MessageLookupByLibrary.simpleMessage(
      "Lägg till din recension",
    ),
    "add_coupon_code": MessageLookupByLibrary.simpleMessage(
      "Lägg till kupongkod",
    ),
    "address": MessageLookupByLibrary.simpleMessage("Adress"),
    "agree_terms": MessageLookupByLibrary.simpleMessage(
      "Jag godkänner villkoren",
    ),
    "airConditioning": MessageLookupByLibrary.simpleMessage(
      "Luftkonditionering",
    ),
    "alerts": MessageLookupByLibrary.simpleMessage("Varningar"),
    "all": MessageLookupByLibrary.simpleMessage("Alla"),
    "allScheduledCalls": MessageLookupByLibrary.simpleMessage(
      "Alla schemalagda samtal",
    ),
    "allUsers": MessageLookupByLibrary.simpleMessage("Alla Användare"),
    "almostDoneContinueFillingOutTheInformation":
        MessageLookupByLibrary.simpleMessage(
          "Nästan klart. Fortsätt fylla i informationen",
        ),
    "alreadyHaveAnAccount": MessageLookupByLibrary.simpleMessage(
      "Har du redan ett konto,",
    ),
    "amount_reserved": MessageLookupByLibrary.simpleMessage(
      "Belopp reserverat via Xescrow",
    ),
    "approved": MessageLookupByLibrary.simpleMessage("Godkänd"),
    "areYouSureYouWantToCloseTheApp": MessageLookupByLibrary.simpleMessage(
      "Är du säker på att du vill stänga appen?",
    ),
    "areYouSureYouWantToDeleteYourAccount":
        MessageLookupByLibrary.simpleMessage(
          "Är du säker på att du vill ta bort ditt konto?",
        ),
    "are_you_sure_exit": MessageLookupByLibrary.simpleMessage(
      "Är du säker på att du vill avsluta?",
    ),
    "attachDocument": MessageLookupByLibrary.simpleMessage("Dokument"),
    "attachFile": MessageLookupByLibrary.simpleMessage("Bifoga fil"),
    "auction": MessageLookupByLibrary.simpleMessage("Auktion"),
    "auctions": MessageLookupByLibrary.simpleMessage("Auktioner"),
    "audioType": MessageLookupByLibrary.simpleMessage("Ljud"),
    "awayFromYourLocation": m2,
    "back": MessageLookupByLibrary.simpleMessage("Tillbaka"),
    "bad": MessageLookupByLibrary.simpleMessage("Dålig"),
    "balcony": MessageLookupByLibrary.simpleMessage("Balkong"),
    "balconyTerrace": MessageLookupByLibrary.simpleMessage("Balkong/Terrass"),
    "bank_card_number": MessageLookupByLibrary.simpleMessage("Bankkortsnummer"),
    "bank_details": MessageLookupByLibrary.simpleMessage("Bankdetaljer"),
    "bathroom": MessageLookupByLibrary.simpleMessage("Badrum"),
    "bbqArea": MessageLookupByLibrary.simpleMessage("Grillplats"),
    "beTheFirstToReviewThisProperty": MessageLookupByLibrary.simpleMessage(
      "Var först med att recensera denna fastighet",
    ),
    "bedroom": MessageLookupByLibrary.simpleMessage("Sovrum"),
    "bestConstructionCompanies": MessageLookupByLibrary.simpleMessage(
      "Bästa byggföretag",
    ),
    "betterCallManagement": MessageLookupByLibrary.simpleMessage(
      "Bättre samtalshantering, bättre produktivitet",
    ),
    "bikeStorage": MessageLookupByLibrary.simpleMessage("Cykelförvaring"),
    "bio": MessageLookupByLibrary.simpleMessage("Bio"),
    "blockConfirmMessage": MessageLookupByLibrary.simpleMessage(
      "De kan inte ringa eller skicka meddelanden till dig, och du ser dem inte i dina listor. Du kan avblockera dem när som helst i Inställningar.",
    ),
    "blockConfirmTitle": m3,
    "blockUser": MessageLookupByLibrary.simpleMessage("Blockera användare"),
    "blockedUsers": MessageLookupByLibrary.simpleMessage(
      "Blockerade användare",
    ),
    "blog": MessageLookupByLibrary.simpleMessage("Blogg"),
    "bookmarks": MessageLookupByLibrary.simpleMessage("Favoriter"),
    "brief": MessageLookupByLibrary.simpleMessage("Kortfattat"),
    "buy": MessageLookupByLibrary.simpleMessage("Köp"),
    "buyerInformation": MessageLookupByLibrary.simpleMessage(
      "Köparinformation",
    ),
    "buyer_information": MessageLookupByLibrary.simpleMessage(
      "Köparinformation",
    ),
    "cableTV": MessageLookupByLibrary.simpleMessage("Kabel-TV"),
    "cafeteria": MessageLookupByLibrary.simpleMessage("Kafeteria"),
    "call": MessageLookupByLibrary.simpleMessage("Ring"),
    "callBalance": MessageLookupByLibrary.simpleMessage("Samtalssaldo"),
    "callDecline": MessageLookupByLibrary.simpleMessage("Avvisa"),
    "callDetails": MessageLookupByLibrary.simpleMessage("Samtalsdetaljer"),
    "callDuration": MessageLookupByLibrary.simpleMessage("Samtalslängd"),
    "callEndedWithDuration": m4,
    "callEndsIn30Seconds": MessageLookupByLibrary.simpleMessage(
      "Samtalet avslutas om 30 sekunder",
    ),
    "callErrorMissingId": MessageLookupByLibrary.simpleMessage(
      "Fel: inget samtals-id angavs",
    ),
    "callInformation": MessageLookupByLibrary.simpleMessage(
      "Samtalsinformation",
    ),
    "callNotAnswered": MessageLookupByLibrary.simpleMessage("Inget svar"),
    "callNotificationRationale": MessageLookupByLibrary.simpleMessage(
      "SnapCalls behöver aviseringar för att ringa och visa inkommande samtal när appen är stängd.",
    ),
    "callNow": MessageLookupByLibrary.simpleMessage("Ring nu"),
    "callNowOnWhatsapp": MessageLookupByLibrary.simpleMessage(
      "Ring nu på Whatsapp",
    ),
    "callReasonHint": MessageLookupByLibrary.simpleMessage(
      "t.ex. Gå igenom det nya erbjudandet",
    ),
    "callReasonNotSpecified": MessageLookupByLibrary.simpleMessage(
      "Ingen anledning angiven",
    ),
    "callReasonOptionalLabel": MessageLookupByLibrary.simpleMessage(
      "Anledning till samtalet (valfritt)",
    ),
    "callStatusAccepted": MessageLookupByLibrary.simpleMessage("Accepterad"),
    "callStatusCancelled": MessageLookupByLibrary.simpleMessage("Avbruten"),
    "callStatusCompleted": MessageLookupByLibrary.simpleMessage("Slutförd"),
    "callStatusEnded": MessageLookupByLibrary.simpleMessage("Avslutad"),
    "callStatusPending": MessageLookupByLibrary.simpleMessage("Väntande"),
    "callStatusRejected": MessageLookupByLibrary.simpleMessage("Avvisad"),
    "callTimeIsUp": MessageLookupByLibrary.simpleMessage(
      "Samtalstiden är slut",
    ),
    "callTimeLeft": m5,
    "callTypeLabel": MessageLookupByLibrary.simpleMessage("Samtalstyp"),
    "callTypeVideoCall": MessageLookupByLibrary.simpleMessage("Videosamtal"),
    "callTypeVoiceCall": MessageLookupByLibrary.simpleMessage("Röstsamtal"),
    "callWithName": m6,
    "callerLabel": MessageLookupByLibrary.simpleMessage("Uppringare"),
    "calls": MessageLookupByLibrary.simpleMessage("Samtal"),
    "cancel": MessageLookupByLibrary.simpleMessage("Avbryt"),
    "cancelCall": MessageLookupByLibrary.simpleMessage("Avbryt samtal"),
    "cannotCallYourself": MessageLookupByLibrary.simpleMessage(
      "Du kan inte ringa dig själv.",
    ),
    "carChargingStations": MessageLookupByLibrary.simpleMessage(
      "Biluppladdningsstationer (EL-uppladdning)",
    ),
    "carak": MessageLookupByLibrary.simpleMessage("Carak"),
    "card_number": MessageLookupByLibrary.simpleMessage("Kortnummer"),
    "categories": MessageLookupByLibrary.simpleMessage("Kategorier"),
    "categoryName": MessageLookupByLibrary.simpleMessage("Kategorinamn"),
    "categoryNameHint": MessageLookupByLibrary.simpleMessage(
      "t.ex. Arbete, Familj...",
    ),
    "changePassRequestSuccess": MessageLookupByLibrary.simpleMessage(
      "Din begäran om lösenordsändring skickades till administratörerna, de kommer att kontakta dig snart",
    ),
    "changePassword": MessageLookupByLibrary.simpleMessage("Ändra lösenord"),
    "changeStatus": MessageLookupByLibrary.simpleMessage("Ändra status"),
    "change_language": MessageLookupByLibrary.simpleMessage("Ändra språk"),
    "changedMyMind": MessageLookupByLibrary.simpleMessage("Jag ångrade mig"),
    "chat": MessageLookupByLibrary.simpleMessage("Chatt"),
    "chatQuickReplies": MessageLookupByLibrary.simpleMessage("Snabbsvar"),
    "chatQuickReplyBusy": MessageLookupByLibrary.simpleMessage(
      "Jag är upptagen just nu.",
    ),
    "chatQuickReplyCallSoon": MessageLookupByLibrary.simpleMessage(
      "Jag ringer dig snart.",
    ),
    "chatQuickReplySchedule": MessageLookupByLibrary.simpleMessage(
      "Låt oss boka en tid.",
    ),
    "chats": MessageLookupByLibrary.simpleMessage("Chattar"),
    "checkConnectionAndRetry": MessageLookupByLibrary.simpleMessage(
      "Kontrollera din internetanslutning och försök igen.",
    ),
    "checkOutThisAd": MessageLookupByLibrary.simpleMessage(
      "Kolla in denna annons",
    ),
    "checkPrivacy": MessageLookupByLibrary.simpleMessage(
      "Genom att skapa ett konto godkänner du våra användarvillkor och integritetspolicy",
    ),
    "chooseSection": MessageLookupByLibrary.simpleMessage("Välj sektion"),
    "clearSearch": MessageLookupByLibrary.simpleMessage("Rensa sökning"),
    "clubhouse": MessageLookupByLibrary.simpleMessage("Klubbhus"),
    "codeResend": MessageLookupByLibrary.simpleMessage("Kod skickades igen"),
    "codeResendError": MessageLookupByLibrary.simpleMessage(
      "Fel vid återsändning av kod",
    ),
    "come_back": MessageLookupByLibrary.simpleMessage("Kom tillbaka"),
    "comment": MessageLookupByLibrary.simpleMessage("Kommentar"),
    "common_cancel": MessageLookupByLibrary.simpleMessage("Avbryt"),
    "common_confirm": MessageLookupByLibrary.simpleMessage("Bekräfta"),
    "common_error": MessageLookupByLibrary.simpleMessage("Fel"),
    "common_next": MessageLookupByLibrary.simpleMessage("Nästa"),
    "common_no": MessageLookupByLibrary.simpleMessage("Nej"),
    "common_ok": MessageLookupByLibrary.simpleMessage("OK"),
    "common_somethingWentWrong": MessageLookupByLibrary.simpleMessage(
      "Något gick fel. Starta om appen.",
    ),
    "common_success": MessageLookupByLibrary.simpleMessage("Framgång"),
    "common_yes": MessageLookupByLibrary.simpleMessage("Ja"),
    "communityGarden": MessageLookupByLibrary.simpleMessage(
      "Gemensam trädgård",
    ),
    "compareBetweenItems": MessageLookupByLibrary.simpleMessage(
      "jämför mellan objekt",
    ),
    "complete_booking": MessageLookupByLibrary.simpleMessage("Slutför bokning"),
    "conciergeService": MessageLookupByLibrary.simpleMessage(
      "Concierge-service",
    ),
    "conferenceRooms": MessageLookupByLibrary.simpleMessage("Konferensrum"),
    "confirm": MessageLookupByLibrary.simpleMessage("Bekräfta"),
    "confirmPassword": MessageLookupByLibrary.simpleMessage(
      "Bekräfta lösenord",
    ),
    "confirmSubscription": MessageLookupByLibrary.simpleMessage(
      "Bekräfta prenumeration",
    ),
    "confirmSubscriptionMessage": m7,
    "confirm_order": MessageLookupByLibrary.simpleMessage("Bekräfta order"),
    "confirm_password": MessageLookupByLibrary.simpleMessage(
      "Bekräfta nytt lösenord",
    ),
    "connecting": MessageLookupByLibrary.simpleMessage("Ansluter..."),
    "constructionCompanies": MessageLookupByLibrary.simpleMessage(
      "Byggföretag",
    ),
    "contactAddedSuccessfully": MessageLookupByLibrary.simpleMessage(
      "Kontakten lades till framgångsrikt",
    ),
    "contactDetailsTitle": MessageLookupByLibrary.simpleMessage(
      "Kontaktdetaljer",
    ),
    "contactInformation": MessageLookupByLibrary.simpleMessage(
      "Kontaktinformation",
    ),
    "contactNotRegisteredMessage": MessageLookupByLibrary.simpleMessage(
      "Bjud in dem att ladda ner appen och registrera sig så att ni kan chatta och ringa varandra.",
    ),
    "contactNotRegisteredTitle": MessageLookupByLibrary.simpleMessage(
      "Har inte gått med i Snap Calls än",
    ),
    "contactStatusCheckFailed": MessageLookupByLibrary.simpleMessage(
      "Kunde inte kontrollera om den här kontakten har gått med än.",
    ),
    "contactUs": MessageLookupByLibrary.simpleMessage("Kontakta oss"),
    "continueAsAGuest": MessageLookupByLibrary.simpleMessage(
      "Fortsätt som gäst",
    ),
    "continueBtn": MessageLookupByLibrary.simpleMessage("Fortsätt"),
    "couldNotLoadImage": MessageLookupByLibrary.simpleMessage(
      "Kunde inte läsa in bilden",
    ),
    "coupon_code": MessageLookupByLibrary.simpleMessage("Lägg till kupongkod"),
    "createAd": MessageLookupByLibrary.simpleMessage("Skapa annons"),
    "createAdFormIndividuals": MessageLookupByLibrary.simpleMessage(
      "Skapa annonsformulär (Privatpersoner)",
    ),
    "createNewAccount": MessageLookupByLibrary.simpleMessage(
      "Skapa nytt konto",
    ),
    "create_account": MessageLookupByLibrary.simpleMessage("Skapa nytt konto"),
    "current_orders": MessageLookupByLibrary.simpleMessage("Nuvarande ordrar"),
    "customDuration": MessageLookupByLibrary.simpleMessage("Anpassad"),
    "cvv": MessageLookupByLibrary.simpleMessage("CVV"),
    "cvv_code": MessageLookupByLibrary.simpleMessage("CVV-kod"),
    "data_review": MessageLookupByLibrary.simpleMessage("Dataöversyn"),
    "date": MessageLookupByLibrary.simpleMessage("Datum"),
    "dateToday": MessageLookupByLibrary.simpleMessage("Idag"),
    "dateTomorrow": MessageLookupByLibrary.simpleMessage("Imorgon"),
    "dateYesterday": MessageLookupByLibrary.simpleMessage("Igår"),
    "days": MessageLookupByLibrary.simpleMessage("Dagar"),
    "defaultUserName": MessageLookupByLibrary.simpleMessage("Användare"),
    "deleteAccount": MessageLookupByLibrary.simpleMessage("Ta bort konto"),
    "deleteAccountConfirm": MessageLookupByLibrary.simpleMessage(
      "Radera permanent",
    ),
    "deleteAccountMessage": MessageLookupByLibrary.simpleMessage(
      "Detta raderar permanent ditt konto, din profil, dina kontakter, chattar och samtalshistorik. Det kan inte ångras.",
    ),
    "deleteAccountTitle": MessageLookupByLibrary.simpleMessage(
      "Radera ditt konto?",
    ),
    "deleteAd": MessageLookupByLibrary.simpleMessage("Ta bort annons"),
    "demoAccountA": MessageLookupByLibrary.simpleMessage(
      "Granskare A (+46700000001)",
    ),
    "demoAccountB": MessageLookupByLibrary.simpleMessage(
      "Granskare B (+46700000002)",
    ),
    "demoAccountSubtitle": MessageLookupByLibrary.simpleMessage(
      "Tryck för att automatiskt fylla i testuppgifter",
    ),
    "demoAccountsTitle": MessageLookupByLibrary.simpleMessage(
      "Demokonton (App Store-granskning)",
    ),
    "didntReceiveTheVerificationCoderesendTheVerificationCode":
        MessageLookupByLibrary.simpleMessage(
          "Fick du inte verifieringskoden? <a>Skicka verifieringskoden igen</a>",
        ),
    "displayAd": MessageLookupByLibrary.simpleMessage("Visa annons"),
    "doNotLetTheCostStopYou": MessageLookupByLibrary.simpleMessage(
      "Låt inte kostnaden stoppa dig... med Cark har vi fixat det åt dig",
    ),
    "doNotShowAgain": MessageLookupByLibrary.simpleMessage("Visa inte igen"),
    "dogPark": MessageLookupByLibrary.simpleMessage("Hundpark"),
    "dontHaveAnAccount": MessageLookupByLibrary.simpleMessage(
      "Har du inte ett konto,",
    ),
    "duration": MessageLookupByLibrary.simpleMessage("Längd"),
    "durationShort": MessageLookupByLibrary.simpleMessage("Varaktighet"),
    "electricity": MessageLookupByLibrary.simpleMessage("El"),
    "elevator": MessageLookupByLibrary.simpleMessage("Hiss"),
    "email": MessageLookupByLibrary.simpleMessage("E-post"),
    "email_or_phone": MessageLookupByLibrary.simpleMessage(
      "E-post eller mobilnummer",
    ),
    "emergency_services": MessageLookupByLibrary.simpleMessage("Akutservice"),
    "emojis": MessageLookupByLibrary.simpleMessage("Emojier"),
    "emptyAddMembersMessage": MessageLookupByLibrary.simpleMessage(
      "Alla tillgängliga användare är redan med i gruppen.",
    ),
    "emptyAddMembersTitle": MessageLookupByLibrary.simpleMessage(
      "Ingen kvar att lägga till",
    ),
    "emptyBlockedMessage": MessageLookupByLibrary.simpleMessage(
      "Personer du blockerar kan inte ringa eller skriva till dig. Du kan blockera någon från deras profil eller chatt.",
    ),
    "emptyCallsMessage": MessageLookupByLibrary.simpleMessage(
      "Din samtalshistorik visas här. Starta ett röst- eller videosamtal från Hem.",
    ),
    "emptyCallsTitle": MessageLookupByLibrary.simpleMessage("Inga samtal ännu"),
    "emptyCategoryMessage": MessageLookupByLibrary.simpleMessage(
      "Lägg till en kontakt i kategorin eller välj en annan ovan.",
    ),
    "emptyCategoryTitle": MessageLookupByLibrary.simpleMessage(
      "Inga kontakter i den här kategorin",
    ),
    "emptyChatMessage": MessageLookupByLibrary.simpleMessage(
      "Säg hej för att starta konversationen, eller schemalägg ett samtal.",
    ),
    "emptyChatTitle": MessageLookupByLibrary.simpleMessage(
      "Inga meddelanden ännu",
    ),
    "emptyContactsMessage": MessageLookupByLibrary.simpleMessage(
      "Lägg till dem du pratar mest med och ring dem med ett tryck.",
    ),
    "emptyContactsTitle": MessageLookupByLibrary.simpleMessage(
      "Din kontaktlista är tom",
    ),
    "emptyGroupsAction": MessageLookupByLibrary.simpleMessage("Skapa en grupp"),
    "emptyGroupsMessage": MessageLookupByLibrary.simpleMessage(
      "Skapa en grupp för att ringa flera personer samtidigt.",
    ),
    "emptyGroupsTitle": MessageLookupByLibrary.simpleMessage(
      "Inga grupper ännu",
    ),
    "emptyNotificationsMessage": MessageLookupByLibrary.simpleMessage(
      "Samtalspåminnelser, missade samtal och uppdateringar visas här.",
    ),
    "emptyNotificationsTitle": MessageLookupByLibrary.simpleMessage(
      "Du är helt uppdaterad",
    ),
    "emptyPlansMessage": MessageLookupByLibrary.simpleMessage(
      "Abonnemang blir tillgängliga snart. Dra nedåt för att uppdatera.",
    ),
    "emptyProfileCallsMessage": MessageLookupByLibrary.simpleMessage(
      "Använd samtalsknapparna ovan för att starta ett röst- eller videosamtal.",
    ),
    "emptyProfileCallsTitle": MessageLookupByLibrary.simpleMessage(
      "Inga samtal tillsammans ännu",
    ),
    "emptyScheduledMessage": MessageLookupByLibrary.simpleMessage(
      "Planera ett samtal i förväg: välj en person, en tid och en anledning. Ni blir båda påminda när det är dags.",
    ),
    "emptyScheduledTitle": MessageLookupByLibrary.simpleMessage(
      "Inga schemalagda samtal ännu",
    ),
    "emptySearchMessage": MessageLookupByLibrary.simpleMessage(
      "Prova ett annat namn eller telefonnummer.",
    ),
    "emptyUsersMessage": MessageLookupByLibrary.simpleMessage(
      "När personer går med i SnapCalls visas de här, redo för röst- eller videosamtal.",
    ),
    "emptyUsersTitle": MessageLookupByLibrary.simpleMessage("Ingen här ännu"),
    "endCallTooltip": MessageLookupByLibrary.simpleMessage("Avsluta samtal"),
    "endTime": MessageLookupByLibrary.simpleMessage("Sluttid"),
    "end_date": MessageLookupByLibrary.simpleMessage("Slutdatum"),
    "end_time": MessageLookupByLibrary.simpleMessage("Sluttid"),
    "energyEfficientAppliances": MessageLookupByLibrary.simpleMessage(
      "Energieffektiva apparater",
    ),
    "engineeringOffices": MessageLookupByLibrary.simpleMessage(
      "Ingenjörskontor",
    ),
    "enterBasicDetails": MessageLookupByLibrary.simpleMessage(
      "Ange område, syfte, typ och detaljer",
    ),
    "enterConfirmationCode": MessageLookupByLibrary.simpleMessage(
      "Ange bekräftelsekod",
    ),
    "enterDurationMinutes": MessageLookupByLibrary.simpleMessage(
      "Ange minuter",
    ),
    "enterNewPassword": MessageLookupByLibrary.simpleMessage(
      "Ange nytt lösenord",
    ),
    "enterOtpCode": MessageLookupByLibrary.simpleMessage("Ange OTP-kod"),
    "enterPriceCorrectly": MessageLookupByLibrary.simpleMessage(
      "Ange priset i korrekt format (valfritt fält)",
    ),
    "enterThe4NumbersThatWereSentToYourPhone": m8,
    "enterTheCode": MessageLookupByLibrary.simpleMessage("Ange koden"),
    "enterValidDuration": MessageLookupByLibrary.simpleMessage(
      "Ange en giltig varaktighet i minuter.",
    ),
    "environmentFacilities": MessageLookupByLibrary.simpleMessage(
      "Miljö/Bekvämligheter",
    ),
    "error": MessageLookupByLibrary.simpleMessage("Fel"),
    "errorHandler_badGateway": MessageLookupByLibrary.simpleMessage(
      "Ogiltiga data. Försök igen.",
    ),
    "errorHandler_badRequest": MessageLookupByLibrary.simpleMessage(
      "Felaktig begäran. Försök igen senare.",
    ),
    "errorHandler_cacheError": MessageLookupByLibrary.simpleMessage(
      "Cachefel. Försök igen senare.",
    ),
    "errorHandler_conflict": MessageLookupByLibrary.simpleMessage(
      "Konflikt hittades. Försök igen senare.",
    ),
    "errorHandler_connectionError": MessageLookupByLibrary.simpleMessage(
      "Anslutning till servern misslyckades.",
    ),
    "errorHandler_connectionTimeout": MessageLookupByLibrary.simpleMessage(
      "Anslutningstimeout med servern.",
    ),
    "errorHandler_forbidden": MessageLookupByLibrary.simpleMessage(
      "Förbjuden begäran. Försök igen senare.",
    ),
    "errorHandler_genericError": MessageLookupByLibrary.simpleMessage(
      "Något gick fel. Försök igen senare.",
    ),
    "errorHandler_internalServerError": MessageLookupByLibrary.simpleMessage(
      "Något gick fel. Försök igen senare.",
    ),
    "errorHandler_methodNotAllowed": MessageLookupByLibrary.simpleMessage(
      "Ej stöds. Försök igen senare.",
    ),
    "errorHandler_movedPermanently": MessageLookupByLibrary.simpleMessage(
      "Denna URL är inte längre tillgänglig.",
    ),
    "errorHandler_multipleChoices": MessageLookupByLibrary.simpleMessage(
      "Välj ett alternativ för att fortsätta.",
    ),
    "errorHandler_noContent": MessageLookupByLibrary.simpleMessage(
      "Framgång utan innehåll.",
    ),
    "errorHandler_noInternet": MessageLookupByLibrary.simpleMessage(
      "Kontrollera din internetanslutning.",
    ),
    "errorHandler_notFound": MessageLookupByLibrary.simpleMessage(
      "URL hittades inte. Försök igen senare.",
    ),
    "errorHandler_paymentRequired": MessageLookupByLibrary.simpleMessage(
      "Betalning krävs.",
    ),
    "errorHandler_permanentRedirect": MessageLookupByLibrary.simpleMessage(
      "Permanent omdirigering. Metod och kropp kommer inte att ändras.",
    ),
    "errorHandler_receiveTimeout": MessageLookupByLibrary.simpleMessage(
      "Mottagningstimeout i anslutning med servern.",
    ),
    "errorHandler_requestCancelled": MessageLookupByLibrary.simpleMessage(
      "Begäran till servern avbröts.",
    ),
    "errorHandler_sendTimeout": MessageLookupByLibrary.simpleMessage(
      "Sändningstimeout i anslutning med servern.",
    ),
    "errorHandler_serviceUnavailable": MessageLookupByLibrary.simpleMessage(
      "Servern är under underhåll.",
    ),
    "errorHandler_somethingWentWrong": MessageLookupByLibrary.simpleMessage(
      "Något gick fel.",
    ),
    "errorHandler_success": MessageLookupByLibrary.simpleMessage("Framgång"),
    "errorHandler_timeout": MessageLookupByLibrary.simpleMessage(
      "Begäran gick ut på tid. Försök igen senare.",
    ),
    "errorHandler_tooManyRequests": MessageLookupByLibrary.simpleMessage(
      "För många begäranden. Försök igen senare.",
    ),
    "errorHandler_unauthorized": MessageLookupByLibrary.simpleMessage(
      "Användare obehörig. Försök igen senare.",
    ),
    "errorHandler_unavailableForLegalReasons":
        MessageLookupByLibrary.simpleMessage(
          "Åtkomst nekad av juridiska skäl.",
        ),
    "errorHandler_unknownError": MessageLookupByLibrary.simpleMessage(
      "Ett okänt fel uppstod.",
    ),
    "errorHandler_unprocessableContent": MessageLookupByLibrary.simpleMessage(
      "Obearbetningsbar data. Kontrollera och försök igen.",
    ),
    "errorWidgets_errorCode": MessageLookupByLibrary.simpleMessage("Felkod"),
    "errorWidgets_errorContext": MessageLookupByLibrary.simpleMessage(
      "Felkontext",
    ),
    "errorWidgets_errorOccurred": MessageLookupByLibrary.simpleMessage(
      "Ett fel uppstod!",
    ),
    "errorWidgets_errorSummary": MessageLookupByLibrary.simpleMessage(
      "Felöversikt",
    ),
    "errorWidgets_exception": MessageLookupByLibrary.simpleMessage("Undantag"),
    "evaluations": MessageLookupByLibrary.simpleMessage("Bedömningar"),
    "eventSpaces": MessageLookupByLibrary.simpleMessage("Evenemangsutrymmen"),
    "excellent": MessageLookupByLibrary.simpleMessage("Utmärkt"),
    "expiry_date": MessageLookupByLibrary.simpleMessage("Utgångsdatum"),
    "facebook": MessageLookupByLibrary.simpleMessage("Facebook"),
    "failedToLoadSections": MessageLookupByLibrary.simpleMessage(
      "Misslyckades med att ladda sektioner",
    ),
    "failed_to_select_location": MessageLookupByLibrary.simpleMessage(
      "Misslyckades med att välja plats",
    ),
    "fastCall": MessageLookupByLibrary.simpleMessage("Snabba samtal"),
    "featured": MessageLookupByLibrary.simpleMessage("Utvald"),
    "featuredAd": MessageLookupByLibrary.simpleMessage("Utvald annons"),
    "feedback": MessageLookupByLibrary.simpleMessage(
      "Hur var din upplevelse med oss?",
    ),
    "fencedYard": MessageLookupByLibrary.simpleMessage("Inhägnad gård"),
    "findAHomeApartment": MessageLookupByLibrary.simpleMessage(
      "Hitta ett hem, lägenhet",
    ),
    "finish": MessageLookupByLibrary.simpleMessage("Slutför"),
    "fireplace": MessageLookupByLibrary.simpleMessage("Öppna spisen"),
    "firstName": MessageLookupByLibrary.simpleMessage("Förnamn"),
    "first_step": MessageLookupByLibrary.simpleMessage("Första steget"),
    "forgot": MessageLookupByLibrary.simpleMessage("Glömt lösenord"),
    "forgotPasswordQuestion": MessageLookupByLibrary.simpleMessage(
      "Glömt lösenord?",
    ),
    "forgotPasswordWord": MessageLookupByLibrary.simpleMessage(
      "Glömt lösenord",
    ),
    "forgot_password": MessageLookupByLibrary.simpleMessage("Glömt lösenord?"),
    "full_name": MessageLookupByLibrary.simpleMessage("Fullständigt namn"),
    "fullyFurnished": MessageLookupByLibrary.simpleMessage("Fullt möblerad"),
    "gardenYard": MessageLookupByLibrary.simpleMessage("Trädgård/Gård"),
    "gasSupply": MessageLookupByLibrary.simpleMessage("Gasförsörjning"),
    "gatedCommunity": MessageLookupByLibrary.simpleMessage("Gated community"),
    "general_error": m9,
    "good": MessageLookupByLibrary.simpleMessage("Bra"),
    "grandTotal": MessageLookupByLibrary.simpleMessage("Totalsumma"),
    "grand_total": MessageLookupByLibrary.simpleMessage(
      "Totalsumma (moms inkluderad)",
    ),
    "greenBuildingCertification": MessageLookupByLibrary.simpleMessage(
      "Grön byggcertifiering (LEED, ENERGY STAR)",
    ),
    "groupActiveMembers": m10,
    "groupAdd": MessageLookupByLibrary.simpleMessage("Lägg till"),
    "groupAddMember": MessageLookupByLibrary.simpleMessage("Lägg till medlem"),
    "groupAddNew": MessageLookupByLibrary.simpleMessage("Lägg till ny grupp"),
    "groupAddedSuccessfully": MessageLookupByLibrary.simpleMessage(
      "Gruppen har lagts till",
    ),
    "groupCallBalance": MessageLookupByLibrary.simpleMessage(
      "Saldo för gruppsamtal",
    ),
    "groupCallEnded": MessageLookupByLibrary.simpleMessage(
      "Gruppsamtalet har avslutats",
    ),
    "groupCallStarted": MessageLookupByLibrary.simpleMessage(
      "Gruppsamtalet har startat",
    ),
    "groupCallTitle": MessageLookupByLibrary.simpleMessage("Gruppsamtal"),
    "groupDescription": MessageLookupByLibrary.simpleMessage("Beskrivning"),
    "groupEndCall": MessageLookupByLibrary.simpleMessage("Avsluta"),
    "groupMemberAddedSuccessfully": MessageLookupByLibrary.simpleMessage(
      "Medlemmen har lagts till",
    ),
    "groupMembersCount": m11,
    "groupName": MessageLookupByLibrary.simpleMessage("Gruppnamn"),
    "groupNameRequired": MessageLookupByLibrary.simpleMessage(
      "Ange ett gruppnamn",
    ),
    "groupNoGroupsFound": MessageLookupByLibrary.simpleMessage(
      "Inga grupper hittades",
    ),
    "groupOwner": m12,
    "groupSearchUsersHint": MessageLookupByLibrary.simpleMessage(
      "Sök efter användare...",
    ),
    "groupStartCall": MessageLookupByLibrary.simpleMessage("Starta"),
    "groupUnknownOwner": MessageLookupByLibrary.simpleMessage("Okänd"),
    "groupYou": MessageLookupByLibrary.simpleMessage("Du"),
    "groups": MessageLookupByLibrary.simpleMessage("Grupper"),
    "guestLabel": MessageLookupByLibrary.simpleMessage("Gäst"),
    "gymFitnessCenter": MessageLookupByLibrary.simpleMessage(
      "Gym/Fitnesscenter",
    ),
    "heating": MessageLookupByLibrary.simpleMessage("Uppvärmning"),
    "hello": m13,
    "helloFillInTheDetailsOfYourProperty": MessageLookupByLibrary.simpleMessage(
      "Hej, Fyll i detaljerna för din <a>fastighet</a>",
    ),
    "highSpeedInternet": MessageLookupByLibrary.simpleMessage(
      "Höghastighetsinternet",
    ),
    "home": MessageLookupByLibrary.simpleMessage("Hem"),
    "homeChooseContact": MessageLookupByLibrary.simpleMessage(
      "Välj vem du vill boka med",
    ),
    "homeContacts": MessageLookupByLibrary.simpleMessage("Kontakter"),
    "homeLoadMore": MessageLookupByLibrary.simpleMessage("Läs in fler"),
    "homeNoContactsYet": MessageLookupByLibrary.simpleMessage(
      "Inga kontakter ännu",
    ),
    "homeOffice": MessageLookupByLibrary.simpleMessage("Hemkontor"),
    "homeShowLess": MessageLookupByLibrary.simpleMessage("Visa mindre"),
    "homeTheater": MessageLookupByLibrary.simpleMessage("Hemma bio"),
    "how_was_your_experience_with_us": MessageLookupByLibrary.simpleMessage(
      "Hur var din upplevelse med oss?",
    ),
    "i_agree_on": MessageLookupByLibrary.simpleMessage("Jag godkänner"),
    "ignore": MessageLookupByLibrary.simpleMessage("Ignorera"),
    "includePropertyImagesOnly": MessageLookupByLibrary.simpleMessage(
      "Inkludera endast fastighetsrelaterade bilder (valfritt fält)",
    ),
    "incomingCallNotificationBody": m14,
    "incomingCallNotificationTitle": MessageLookupByLibrary.simpleMessage(
      "Inkommande samtal",
    ),
    "incomingVideoCall": MessageLookupByLibrary.simpleMessage(
      "Inkommande videosamtal",
    ),
    "incomingVoiceCall": MessageLookupByLibrary.simpleMessage(
      "Inkommande röstsamtal",
    ),
    "indoorPool": MessageLookupByLibrary.simpleMessage("Inomhuspool"),
    "instagram": MessageLookupByLibrary.simpleMessage("Instagram"),
    "instantAudioCall": MessageLookupByLibrary.simpleMessage(
      "Direkt röstsamtal",
    ),
    "instantCallLabel": MessageLookupByLibrary.simpleMessage("Direktsamtal"),
    "instantVideoCall": MessageLookupByLibrary.simpleMessage(
      "Direkt videosamtal",
    ),
    "internetWiFi": MessageLookupByLibrary.simpleMessage("Internet/Wi-Fi"),
    "inviteMessage": m15,
    "iqd": MessageLookupByLibrary.simpleMessage("IQD"),
    "join": MessageLookupByLibrary.simpleMessage("Gå med"),
    "kitchen": MessageLookupByLibrary.simpleMessage("Kök"),
    "language": MessageLookupByLibrary.simpleMessage("Språk"),
    "lastName": MessageLookupByLibrary.simpleMessage("Efternamn"),
    "laundryRoom": MessageLookupByLibrary.simpleMessage("Tvättrum"),
    "leave_your_message": MessageLookupByLibrary.simpleMessage(
      "Lämna ditt meddelande",
    ),
    "legalDivisions": MessageLookupByLibrary.simpleMessage(
      "Juridiska avdelningar",
    ),
    "livingRoom": MessageLookupByLibrary.simpleMessage("Vardagsrum"),
    "loading": MessageLookupByLibrary.simpleMessage("Laddar"),
    "locationAndUtilities": MessageLookupByLibrary.simpleMessage(
      "Plats och bekvämligheter",
    ),
    "locationPermissionIsDenied": MessageLookupByLibrary.simpleMessage(
      "Platsbehörighet nekas.",
    ),
    "locationServiceIsDisabled": MessageLookupByLibrary.simpleMessage(
      "Platstjänsten är inaktiverad.",
    ),
    "login": MessageLookupByLibrary.simpleMessage("Logga in"),
    "logout": MessageLookupByLibrary.simpleMessage("Logga ut"),
    "maintenance_services": MessageLookupByLibrary.simpleMessage("Underhåll"),
    "markAllAsRead": MessageLookupByLibrary.simpleMessage(
      "Markera alla som lästa",
    ),
    "meeting_delivery": MessageLookupByLibrary.simpleMessage(
      "Möte äger rum mellan båda parter för att leverera produkten",
    ),
    "mentionAreaSize": MessageLookupByLibrary.simpleMessage(
      "Nämn detaljer som område/storlek",
    ),
    "messageSentSuccessfully": MessageLookupByLibrary.simpleMessage(
      "Meddelandet har skickats",
    ),
    "minutesUnit": MessageLookupByLibrary.simpleMessage("min"),
    "missedCallTitle": MessageLookupByLibrary.simpleMessage("Missat samtal"),
    "modernKitchen": MessageLookupByLibrary.simpleMessage("Modert kök"),
    "month": MessageLookupByLibrary.simpleMessage("Månad"),
    "more": MessageLookupByLibrary.simpleMessage("Mer"),
    "moreOptions": MessageLookupByLibrary.simpleMessage("Fler alternativ"),
    "muteAudio": MessageLookupByLibrary.simpleMessage("Stäng av mikrofon"),
    "myAds": MessageLookupByLibrary.simpleMessage("Mina annonser"),
    "name": MessageLookupByLibrary.simpleMessage("Namn"),
    "newAds": MessageLookupByLibrary.simpleMessage("Nya annonser"),
    "newNotification": MessageLookupByLibrary.simpleMessage("Ny avisering"),
    "newPassword": MessageLookupByLibrary.simpleMessage("Nytt lösenord"),
    "newPasswordConfirmation": MessageLookupByLibrary.simpleMessage(
      "Bekräfta nytt lösenord",
    ),
    "new_password": MessageLookupByLibrary.simpleMessage("Ange nytt lösenord"),
    "next": MessageLookupByLibrary.simpleMessage("Nästa"),
    "no": MessageLookupByLibrary.simpleMessage("Nej"),
    "noBioAvailable": MessageLookupByLibrary.simpleMessage(
      "Ingen biografi tillgänglig för denna användare",
    ),
    "noBlockedUsers": MessageLookupByLibrary.simpleMessage(
      "Du har inte blockerat någon",
    ),
    "noCallsYet": MessageLookupByLibrary.simpleMessage("Inga samtal än"),
    "noMessagesYetStartConversation": MessageLookupByLibrary.simpleMessage(
      "Inga meddelanden än, starta konversationen",
    ),
    "noPlansAvailable": MessageLookupByLibrary.simpleMessage(
      "Inga abonnemang tillgängliga",
    ),
    "noReviews": MessageLookupByLibrary.simpleMessage("Inga recensioner"),
    "noScheduledCallsYet": MessageLookupByLibrary.simpleMessage(
      "Inga schemalagda samtal än",
    ),
    "noSearchResults": MessageLookupByLibrary.simpleMessage(
      "Inga resultat hittades",
    ),
    "noUnitsFound": MessageLookupByLibrary.simpleMessage(
      "Inga enheter hittades",
    ),
    "noUsersFound": MessageLookupByLibrary.simpleMessage(
      "Inga användare hittades",
    ),
    "no_account": MessageLookupByLibrary.simpleMessage(
      "Jag har inget konto, skapa ett",
    ),
    "noiseReductionFeatures": MessageLookupByLibrary.simpleMessage(
      "Bullerreducerande funktioner",
    ),
    "normalAd": MessageLookupByLibrary.simpleMessage("Normal annons"),
    "notAvailable": MessageLookupByLibrary.simpleMessage("Ej tillgänglig"),
    "notes": MessageLookupByLibrary.simpleMessage("Anteckningar"),
    "notificationPermissionTitle": MessageLookupByLibrary.simpleMessage(
      "Tillåt samtalsaviseringar",
    ),
    "notifications": MessageLookupByLibrary.simpleMessage("Notifikationer"),
    "officeAddress": MessageLookupByLibrary.simpleMessage(
      "Fastighetsföretagsadress",
    ),
    "officeName": MessageLookupByLibrary.simpleMessage(
      "Fastighetsföretagsnamn",
    ),
    "oldPassword": MessageLookupByLibrary.simpleMessage("Gammalt lösenord"),
    "on_site_service": MessageLookupByLibrary.simpleMessage("På plats-tjänst"),
    "onboardingHeadline": MessageLookupByLibrary.simpleMessage(
      "Varje samtal med ett syfte,\nvarje minut med värde.",
    ),
    "onboardingSubtitle": MessageLookupByLibrary.simpleMessage(
      "Ange samtalets anledning och längd och börja prata tydligt.",
    ),
    "openEndedCall": MessageLookupByLibrary.simpleMessage("Öppet"),
    "order_accepted": MessageLookupByLibrary.simpleMessage(
      "Orderleveransen har accepterats",
    ),
    "order_code": MessageLookupByLibrary.simpleMessage("orderkod"),
    "order_delivered": MessageLookupByLibrary.simpleMessage(
      "Ordern har levererats",
    ),
    "order_details": MessageLookupByLibrary.simpleMessage("Orderdetaljer"),
    "order_pending": MessageLookupByLibrary.simpleMessage("Ordern förbereds"),
    "order_ready": MessageLookupByLibrary.simpleMessage(
      "Din order är redo för leverans",
    ),
    "orders": MessageLookupByLibrary.simpleMessage("Ordrar"),
    "others": MessageLookupByLibrary.simpleMessage("Andra"),
    "otpIsSendTo": m16,
    "otpMustBe6Digits": MessageLookupByLibrary.simpleMessage(
      "OTP måste vara 6 siffror",
    ),
    "otpResentSuccessfully": MessageLookupByLibrary.simpleMessage(
      "OTP skickades igen",
    ),
    "otp_enter": MessageLookupByLibrary.simpleMessage("Ange OTP-kod"),
    "outdoorSeating": MessageLookupByLibrary.simpleMessage("Utomhus sittplats"),
    "packages": MessageLookupByLibrary.simpleMessage("Paket"),
    "parking": MessageLookupByLibrary.simpleMessage(
      "Parkering (Garage, Infart, Övertäckt parkering)",
    ),
    "parkingLot": MessageLookupByLibrary.simpleMessage("Parkering"),
    "password": MessageLookupByLibrary.simpleMessage("Lösenord"),
    "passwordConfirmation": MessageLookupByLibrary.simpleMessage(
      "Bekräfta lösenord",
    ),
    "passwordMustBeAtLeast8Characters": MessageLookupByLibrary.simpleMessage(
      "Lösenordet måste vara minst 8 tecken",
    ),
    "passwordsDoNotMatch": MessageLookupByLibrary.simpleMessage(
      "Lösenorden matchar inte",
    ),
    "passwordsDoesNotMatch": MessageLookupByLibrary.simpleMessage(
      "Lösenorden matchar inte",
    ),
    "passwordsMatch": MessageLookupByLibrary.simpleMessage(
      "Lösenorden matchar",
    ),
    "payment_details": MessageLookupByLibrary.simpleMessage(
      "Betalningsdetaljer",
    ),
    "payment_method": MessageLookupByLibrary.simpleMessage("Betalningsmetod"),
    "pending": MessageLookupByLibrary.simpleMessage("Väntande"),
    "perMonth": MessageLookupByLibrary.simpleMessage("Per månad"),
    "personalAccount": MessageLookupByLibrary.simpleMessage("Personligt konto"),
    "personal_details": MessageLookupByLibrary.simpleMessage("Personuppgifter"),
    "personal_info": MessageLookupByLibrary.simpleMessage(
      "Personlig information",
    ),
    "petFriendlyFeatures": MessageLookupByLibrary.simpleMessage(
      "Husdjursvänliga funktioner",
    ),
    "phone": MessageLookupByLibrary.simpleMessage("Telefon"),
    "phoneInvalid": MessageLookupByLibrary.simpleMessage(
      "Ange ett giltigt telefonnummer",
    ),
    "phoneInvalidExample": m17,
    "phoneNumber": MessageLookupByLibrary.simpleMessage("Telefonnummer"),
    "phoneNumberAlreadyRegistered": MessageLookupByLibrary.simpleMessage(
      "Telefonnummer redan registrerat",
    ),
    "phoneRequired": MessageLookupByLibrary.simpleMessage(
      "Ange ditt telefonnummer",
    ),
    "photoGallery": MessageLookupByLibrary.simpleMessage("Bildgalleri"),
    "pinIsIncorrect": MessageLookupByLibrary.simpleMessage(
      "PIN-koden är felaktig",
    ),
    "pinterest": MessageLookupByLibrary.simpleMessage("Pinterest"),
    "playground": MessageLookupByLibrary.simpleMessage("Lekplats"),
    "pleaseAcceptTheTermsAndConditions": MessageLookupByLibrary.simpleMessage(
      "Godkänn villkoren",
    ),
    "pleaseConfirmYourNewPassword": MessageLookupByLibrary.simpleMessage(
      "Bekräfta ditt nya lösenord",
    ),
    "pleaseConfirmYourPassword": MessageLookupByLibrary.simpleMessage(
      "Bekräfta ditt lösenord",
    ),
    "pleaseEnterAValidEmail": MessageLookupByLibrary.simpleMessage(
      "Ange en giltig e-post",
    ),
    "pleaseEnterAValidPassword": MessageLookupByLibrary.simpleMessage(
      "Ange ett giltigt lösenord",
    ),
    "pleaseEnterAValidPhoneNumber": MessageLookupByLibrary.simpleMessage(
      "Ange ett giltigt telefonnummer",
    ),
    "pleaseEnterOtp": MessageLookupByLibrary.simpleMessage("Ange OTP"),
    "pleaseEnterTheActivationCode": MessageLookupByLibrary.simpleMessage(
      "Ange aktiveringskoden",
    ),
    "pleaseEnterYourConfirmPassword": MessageLookupByLibrary.simpleMessage(
      "Ange ditt bekräftelselösenord",
    ),
    "pleaseEnterYourEmail": MessageLookupByLibrary.simpleMessage(
      "Ange din e-post",
    ),
    "pleaseEnterYourFirstName": MessageLookupByLibrary.simpleMessage(
      "Ange ditt förnamn",
    ),
    "pleaseEnterYourLastName": MessageLookupByLibrary.simpleMessage(
      "Ange ditt efternamn",
    ),
    "pleaseEnterYourName": MessageLookupByLibrary.simpleMessage(
      "Ange ditt namn",
    ),
    "pleaseEnterYourNewPassword": MessageLookupByLibrary.simpleMessage(
      "Ange ditt nya lösenord",
    ),
    "pleaseEnterYourOldPassword": MessageLookupByLibrary.simpleMessage(
      "Ange ditt gamla lösenord",
    ),
    "pleaseEnterYourPassword": MessageLookupByLibrary.simpleMessage(
      "Ange ditt lösenord",
    ),
    "pleaseEnterYourPhoneNumber": MessageLookupByLibrary.simpleMessage(
      "Ange ditt telefonnummer",
    ),
    "pleaseFillAllFields": MessageLookupByLibrary.simpleMessage(
      "Fyll i alla fält",
    ),
    "pleaseSelectAnImage": MessageLookupByLibrary.simpleMessage(
      "Vänligen välj en bild",
    ),
    "pleaseSelectSection": MessageLookupByLibrary.simpleMessage(
      "Vänligen välj en sektion",
    ),
    "previous_orders": MessageLookupByLibrary.simpleMessage("Tidigare ordrar"),
    "price": MessageLookupByLibrary.simpleMessage("Pris"),
    "priceMustBeAdded": MessageLookupByLibrary.simpleMessage(
      "Pris måste läggas till",
    ),
    "pricePerMonth": m18,
    "privacyAndCondition": MessageLookupByLibrary.simpleMessage(
      "Vår integritet och villkor",
    ),
    "privacyPolicyLink": MessageLookupByLibrary.simpleMessage(
      "integritetspolicyn",
    ),
    "privacy_policy": MessageLookupByLibrary.simpleMessage("Integritetspolicy"),
    "privacy_policy_description": MessageLookupByLibrary.simpleMessage(
      "På Taskura Provider respekterar vi din integritet och är fast beslutna att skydda dina personuppgifter. Vi samlar endast in den information som är nödvändig för att tillhandahålla och förbättra vår tjänst, såsom ditt namn, telefonnummer och plats. Din information kommer inte att delas med några tredje parter utanför tjänstetillhandahållandet, och den lagras med avancerade säkerhetssystem. Genom att använda applikationen godkänner du denna integritetspolicy, och vi kommer att meddela dig om eventuella framtida ändringar i denna policy.",
    ),
    "privateBeachAccess": MessageLookupByLibrary.simpleMessage(
      "Privat strandtillgång",
    ),
    "privateChatDescription": MessageLookupByLibrary.simpleMessage(
      "Privat chatt",
    ),
    "profile": MessageLookupByLibrary.simpleMessage("Profil"),
    "profileMessage": MessageLookupByLibrary.simpleMessage("Meddelande"),
    "profileRecentCalls": MessageLookupByLibrary.simpleMessage(
      "Senaste samtal",
    ),
    "profileUpdatedSuccessfully": MessageLookupByLibrary.simpleMessage(
      "Profilen har uppdaterats",
    ),
    "propertyDescription": MessageLookupByLibrary.simpleMessage(
      "Fastighetsbeskrivning",
    ),
    "propertyDescriptionMustBeAdded": MessageLookupByLibrary.simpleMessage(
      "Fastighetsbeskrivning måste läggas till",
    ),
    "propertyDetails": MessageLookupByLibrary.simpleMessage(
      "Fastighetsdetaljer",
    ),
    "propertyImages": MessageLookupByLibrary.simpleMessage("Fastighetsbilder"),
    "propertyImagesMustBeAdded": MessageLookupByLibrary.simpleMessage(
      "Fastighetsbilder måste läggas till",
    ),
    "propertyType": MessageLookupByLibrary.simpleMessage("Fastighetstyp"),
    "proximityToHospitals": MessageLookupByLibrary.simpleMessage(
      "Närhet till sjukhus",
    ),
    "proximityToParks": MessageLookupByLibrary.simpleMessage(
      "Närhet till parker",
    ),
    "proximityToPublicTransport": MessageLookupByLibrary.simpleMessage(
      "Närhet till kollektivtrafik",
    ),
    "proximityToSchools": MessageLookupByLibrary.simpleMessage(
      "Närhet till skolor",
    ),
    "proximityToShoppingCenters": MessageLookupByLibrary.simpleMessage(
      "Närhet till köpcentrum",
    ),
    "publicAuctions": MessageLookupByLibrary.simpleMessage(
      "Offentliga auktioner",
    ),
    "quantity": MessageLookupByLibrary.simpleMessage("Kvantitet"),
    "quickConnection": MessageLookupByLibrary.simpleMessage("Snabb anslutning"),
    "quickLogin": MessageLookupByLibrary.simpleMessage("Snabbinloggning"),
    "rating": m19,
    "ratings": MessageLookupByLibrary.simpleMessage("Betyg"),
    "readyToExplore": MessageLookupByLibrary.simpleMessage(
      "Redo att utforska?",
    ),
    "realEstateOffices": MessageLookupByLibrary.simpleMessage(
      "Fastighetskontor",
    ),
    "realEstates": MessageLookupByLibrary.simpleMessage("Fastigheter"),
    "realStateOffices": MessageLookupByLibrary.simpleMessage(
      "Fastighetskontor",
    ),
    "reasonForCall": MessageLookupByLibrary.simpleMessage("Samtalsorsak"),
    "receiverLabel": MessageLookupByLibrary.simpleMessage("Mottagare"),
    "receptionArea": MessageLookupByLibrary.simpleMessage("Reception"),
    "recordVoice": MessageLookupByLibrary.simpleMessage("Spela in röst"),
    "recyclingServices": MessageLookupByLibrary.simpleMessage(
      "Återvinningsservice",
    ),
    "region": MessageLookupByLibrary.simpleMessage("Region"),
    "register": MessageLookupByLibrary.simpleMessage("Registrera"),
    "registerAsOffice": MessageLookupByLibrary.simpleMessage(
      "Fastighetsföretag",
    ),
    "registerAsUser": MessageLookupByLibrary.simpleMessage("Användare"),
    "registrationByPhoneNumber": MessageLookupByLibrary.simpleMessage(
      "Registrering via telefonnummer",
    ),
    "registrationSuccessful": MessageLookupByLibrary.simpleMessage(
      "Registreringen lyckades",
    ),
    "reject": MessageLookupByLibrary.simpleMessage("Avvisa"),
    "rejected": MessageLookupByLibrary.simpleMessage("Avvisad"),
    "rememberMe": MessageLookupByLibrary.simpleMessage("Kom ihåg mig"),
    "remember_me": MessageLookupByLibrary.simpleMessage("Kom ihåg mig"),
    "rent": MessageLookupByLibrary.simpleMessage("Hyr"),
    "rentalPrice": MessageLookupByLibrary.simpleMessage("Hyrespris"),
    "reportAlsoBlock": MessageLookupByLibrary.simpleMessage(
      "Blockera också den här användaren",
    ),
    "reportDetailsHint": MessageLookupByLibrary.simpleMessage(
      "Lägg till detaljer (valfritt)",
    ),
    "reportMessage": MessageLookupByLibrary.simpleMessage("Anmäl meddelande"),
    "reportReasonHarassment": MessageLookupByLibrary.simpleMessage(
      "Trakasserier eller mobbning",
    ),
    "reportReasonImpersonation": MessageLookupByLibrary.simpleMessage(
      "Identitetsstöld eller falskt konto",
    ),
    "reportReasonInappropriate": MessageLookupByLibrary.simpleMessage(
      "Olämpligt eller stötande innehåll",
    ),
    "reportReasonOther": MessageLookupByLibrary.simpleMessage("Något annat"),
    "reportReasonSpam": MessageLookupByLibrary.simpleMessage("Skräppost"),
    "reportSent": MessageLookupByLibrary.simpleMessage(
      "Tack. Vårt team granskar din anmälan.",
    ),
    "reportSubmit": MessageLookupByLibrary.simpleMessage("Skicka anmälan"),
    "reportSubtitle": MessageLookupByLibrary.simpleMessage(
      "Berätta vad som är fel. Vårt team granskar varje anmälan inom 24 timmar.",
    ),
    "reportUser": MessageLookupByLibrary.simpleMessage("Anmäl användare"),
    "request": MessageLookupByLibrary.simpleMessage("begäran"),
    "requestSchedule": MessageLookupByLibrary.simpleMessage("Begär schema"),
    "request_details": MessageLookupByLibrary.simpleMessage(
      "Begärandedetaljer",
    ),
    "requests": MessageLookupByLibrary.simpleMessage("Begäranden"),
    "resend": MessageLookupByLibrary.simpleMessage("Skicka igen?"),
    "resendOtp": MessageLookupByLibrary.simpleMessage("Skicka OTP igen"),
    "reset_password": MessageLookupByLibrary.simpleMessage(
      "Återställ lösenord",
    ),
    "restrooms": MessageLookupByLibrary.simpleMessage("Toaletter"),
    "retryLabel": MessageLookupByLibrary.simpleMessage("Försök igen"),
    "rooftopDeck": MessageLookupByLibrary.simpleMessage("Takdäck"),
    "saled": MessageLookupByLibrary.simpleMessage("Såld"),
    "saunaSteamRoom": MessageLookupByLibrary.simpleMessage("Bastu/Ångrum"),
    "save": MessageLookupByLibrary.simpleMessage("Spara"),
    "scheduleAgain": MessageLookupByLibrary.simpleMessage("Schemalägg igen"),
    "scheduleCall": MessageLookupByLibrary.simpleMessage("Schemalägg samtal"),
    "scheduleCallType": MessageLookupByLibrary.simpleMessage("Samtalstyp"),
    "scheduleConfirmDuration": MessageLookupByLibrary.simpleMessage(
      "Bekräfta längd",
    ),
    "scheduleConfirmReason": MessageLookupByLibrary.simpleMessage(
      "Bekräfta anledning",
    ),
    "scheduleCustomDurationSubtitle": MessageLookupByLibrary.simpleMessage(
      "Ange samtalets längd i minuter",
    ),
    "scheduleCustomDurationTitle": MessageLookupByLibrary.simpleMessage(
      "Anpassad längd",
    ),
    "scheduleDateTime": MessageLookupByLibrary.simpleMessage("Datum och tid"),
    "scheduleDetails": MessageLookupByLibrary.simpleMessage("Detaljer"),
    "scheduleMinutes": MessageLookupByLibrary.simpleMessage("minuter"),
    "scheduleNewCall": MessageLookupByLibrary.simpleMessage(
      "Nytt schemalagt samtal",
    ),
    "scheduleOpenDuration": MessageLookupByLibrary.simpleMessage("Öppen längd"),
    "scheduleOpenDurationHint": MessageLookupByLibrary.simpleMessage(
      "Ingen tidsgräns – prata så länge du behöver",
    ),
    "schedulePickDate": MessageLookupByLibrary.simpleMessage("Välj datum"),
    "schedulePickTime": MessageLookupByLibrary.simpleMessage("Välj tid"),
    "scheduleReasonHint": MessageLookupByLibrary.simpleMessage(
      "Skriv anledningen till samtalet",
    ),
    "scheduleReasonShownBeforeAnswer": MessageLookupByLibrary.simpleMessage(
      "Anledningen visas för personen innan de svarar",
    ),
    "scheduleSaveReason": MessageLookupByLibrary.simpleMessage(
      "Spara anledning",
    ),
    "scheduleShort": MessageLookupByLibrary.simpleMessage("Schemalägg"),
    "scheduleTimeInPast": MessageLookupByLibrary.simpleMessage(
      "Välj en tidpunkt i framtiden",
    ),
    "scheduleVoice": MessageLookupByLibrary.simpleMessage("Röst"),
    "scheduleWriteAnotherReason": MessageLookupByLibrary.simpleMessage(
      "Skriv en annan anledning",
    ),
    "scheduleWriteReasonTitle": MessageLookupByLibrary.simpleMessage(
      "Skriv anledningen till samtalet",
    ),
    "schedule_order": MessageLookupByLibrary.simpleMessage("Schemalägg order"),
    "scheduledCalls": MessageLookupByLibrary.simpleMessage(
      "Schemalagda samtal",
    ),
    "scheduling": MessageLookupByLibrary.simpleMessage("Schemaläggning"),
    "scrollForMore": MessageLookupByLibrary.simpleMessage("Scrolla för mer"),
    "search": MessageLookupByLibrary.simpleMessage("Sök"),
    "searchCountry": MessageLookupByLibrary.simpleMessage(
      "Sök land eller landskod",
    ),
    "searchFor": MessageLookupByLibrary.simpleMessage(
      "Sök efter namn eller telefon",
    ),
    "searchNow": MessageLookupByLibrary.simpleMessage("Sök nu"),
    "searchUsersHint": MessageLookupByLibrary.simpleMessage(
      "Sök efter namn eller telefon...",
    ),
    "search_location": MessageLookupByLibrary.simpleMessage("Sök"),
    "second_step": MessageLookupByLibrary.simpleMessage("Andra steget"),
    "seconds": MessageLookupByLibrary.simpleMessage("sekunder"),
    "secondsUnit": MessageLookupByLibrary.simpleMessage("sek"),
    "section": MessageLookupByLibrary.simpleMessage("Sektion"),
    "secure_payment": MessageLookupByLibrary.simpleMessage("Säker betalning"),
    "security24_7": MessageLookupByLibrary.simpleMessage("24/7 Säkerhet"),
    "securityServices": MessageLookupByLibrary.simpleMessage(
      "Säkerhetstjänster",
    ),
    "securitySystem": MessageLookupByLibrary.simpleMessage("Säkerhetssystem"),
    "selectAdType": MessageLookupByLibrary.simpleMessage("Välj annonstyp"),
    "selectArea": MessageLookupByLibrary.simpleMessage("Välj område"),
    "selectCountry": MessageLookupByLibrary.simpleMessage("Välj land"),
    "selectDetailsAccurately": MessageLookupByLibrary.simpleMessage(
      "Välj område, syfte, typ och kategori korrekt",
    ),
    "selectTheTypeOfAdYouWantToAdd": MessageLookupByLibrary.simpleMessage(
      "Välj typ av annons du vill lägga till",
    ),
    "selectType": MessageLookupByLibrary.simpleMessage("Välj typ"),
    "select_location": MessageLookupByLibrary.simpleMessage("Välj plats"),
    "selectedLocation": MessageLookupByLibrary.simpleMessage("Vald plats"),
    "sell": MessageLookupByLibrary.simpleMessage("Sälj"),
    "seller_phone": MessageLookupByLibrary.simpleMessage("Säljarens telefon"),
    "send": MessageLookupByLibrary.simpleMessage("Skicka"),
    "sendInvitation": MessageLookupByLibrary.simpleMessage("Skicka inbjudan"),
    "serviceFee": MessageLookupByLibrary.simpleMessage("Tjänstavgift"),
    "service_advantages": MessageLookupByLibrary.simpleMessage(
      "Tjänstfördelar",
    ),
    "service_description": MessageLookupByLibrary.simpleMessage(
      "Med Cark behöver du inte längre oroa dig för däck! Vi erbjuder högkvalitativ däckbyte, hjulinställning och hjulinställningstjänster, levererade snabbt och effektivt, antingen på centret eller på din plats. Du kan välja bland de bästa märkena, och våra tekniska team garanterar säker installation och optimal prestanda för ditt fordon, så att du kan köra med lugn och ro.",
    ),
    "service_details": MessageLookupByLibrary.simpleMessage("Tjänstdetaljer"),
    "service_features": MessageLookupByLibrary.simpleMessage(
      "Tjänstfunktioner",
    ),
    "service_fee": MessageLookupByLibrary.simpleMessage("Tjänstavgift"),
    "service_price": MessageLookupByLibrary.simpleMessage("Tjänstpris"),
    "service_review": MessageLookupByLibrary.simpleMessage("Tjänstgranskning"),
    "services": MessageLookupByLibrary.simpleMessage("Tjänster"),
    "sessionExpiredMessage": MessageLookupByLibrary.simpleMessage(
      "Din session har gått ut. Logga in igen för att fortsätta.",
    ),
    "sessionExpiredTitle": MessageLookupByLibrary.simpleMessage(
      "Sessionen har gått ut",
    ),
    "sessionInformation": MessageLookupByLibrary.simpleMessage(
      "Sessionsinformation",
    ),
    "settings": MessageLookupByLibrary.simpleMessage("Inställningar"),
    "sewageSystem": MessageLookupByLibrary.simpleMessage("Avloppssystem"),
    "share": MessageLookupByLibrary.simpleMessage("Dela"),
    "shareLink": m20,
    "sharedGym": MessageLookupByLibrary.simpleMessage("Delat gym"),
    "sharedPool": MessageLookupByLibrary.simpleMessage("Delad pool"),
    "skip": MessageLookupByLibrary.simpleMessage("Hoppa över"),
    "smartHomeFeatures": MessageLookupByLibrary.simpleMessage(
      "Smart hem-funktioner",
    ),
    "snapchat": MessageLookupByLibrary.simpleMessage("Snapchat"),
    "socialMediaLinks": MessageLookupByLibrary.simpleMessage(
      "Sociala medier-länkar",
    ),
    "solarPower": MessageLookupByLibrary.simpleMessage("Solenergi"),
    "sold": MessageLookupByLibrary.simpleMessage("Såld"),
    "somethingWentWrong": MessageLookupByLibrary.simpleMessage(
      "Något gick fel",
    ),
    "spare_parts": MessageLookupByLibrary.simpleMessage("Reservdelar"),
    "start": MessageLookupByLibrary.simpleMessage("Starta"),
    "startCall": MessageLookupByLibrary.simpleMessage("Starta samtal"),
    "startTime": MessageLookupByLibrary.simpleMessage("Starttid"),
    "startYourJourney": MessageLookupByLibrary.simpleMessage(
      "Börja din resa för att ansluta utan \ngränser – gå med nu och kom närmare dem som betyder mest.",
    ),
    "start_date": MessageLookupByLibrary.simpleMessage("Startdatum"),
    "start_time": MessageLookupByLibrary.simpleMessage("Starttid"),
    "status": MessageLookupByLibrary.simpleMessage("Status"),
    "statusLabel": MessageLookupByLibrary.simpleMessage("Status"),
    "stc_pay": MessageLookupByLibrary.simpleMessage("STC Pay"),
    "step1": MessageLookupByLibrary.simpleMessage("Steg 1 - Slutför bokning"),
    "step2": MessageLookupByLibrary.simpleMessage("Steg 2 - Välj plats"),
    "step3": MessageLookupByLibrary.simpleMessage(
      "Steg 3 - Granska information",
    ),
    "storageSpace": MessageLookupByLibrary.simpleMessage("Förvaringsutrymme"),
    "store": MessageLookupByLibrary.simpleMessage("Butik"),
    "sub_total": MessageLookupByLibrary.simpleMessage("Delsumma"),
    "subject": MessageLookupByLibrary.simpleMessage("Ämne"),
    "submit": MessageLookupByLibrary.simpleMessage("Skicka"),
    "submitReview": MessageLookupByLibrary.simpleMessage("Skicka recension"),
    "subscribeNow": MessageLookupByLibrary.simpleMessage("Prenumerera nu"),
    "subscribeSuccess": MessageLookupByLibrary.simpleMessage(
      "Prenumerationen lyckades",
    ),
    "subtotal": MessageLookupByLibrary.simpleMessage("Delsumma"),
    "success": MessageLookupByLibrary.simpleMessage("Framgång"),
    "support": MessageLookupByLibrary.simpleMessage("Teknisk support"),
    "swimmingPool": MessageLookupByLibrary.simpleMessage("Simbassäng"),
    "switchCameraTooltip": MessageLookupByLibrary.simpleMessage("Byt kamera"),
    "takePhoto": MessageLookupByLibrary.simpleMessage("Ta foto"),
    "technical_support": MessageLookupByLibrary.simpleMessage(
      "Teknisk support",
    ),
    "technician_services": MessageLookupByLibrary.simpleMessage(
      "Teknikertjänster",
    ),
    "tennisBasketballCourt": MessageLookupByLibrary.simpleMessage(
      "Tennis/Basketplan",
    ),
    "termsAgreePrefix": MessageLookupByLibrary.simpleMessage("Jag godkänner"),
    "termsAnd": MessageLookupByLibrary.simpleMessage("och"),
    "termsMustAccept": MessageLookupByLibrary.simpleMessage(
      "Godkänn användarvillkoren för att fortsätta",
    ),
    "termsOfAddition": MessageLookupByLibrary.simpleMessage(
      "Villkor för tillägg",
    ),
    "termsOfUseEulaSection": MessageLookupByLibrary.simpleMessage(
      "Användarvillkor (EULA) & Innehållsriktlinjer",
    ),
    "termsOfUseLink": MessageLookupByLibrary.simpleMessage("användarvillkoren"),
    "termsZeroTolerance": MessageLookupByLibrary.simpleMessage(
      "Kränkande eller stötande innehåll och användare tolereras inte.",
    ),
    "termsZeroToleranceRule": MessageLookupByLibrary.simpleMessage(
      "1. Nolltoleranspolicy: Allt stötande, sexuellt explicit, kränkande, trakasserande eller skadligt innehåll är strängt förbjudet. Konton som bryter mot detta stängs av omedelbart och permanent.\n\n2. Innehållsmoderering: Vårt modereringsteam granskar alla anmälningar inom 24 timmar och tar bort olämpligt innehåll skyndsamt.\n\n3. Anmäl och blockera: Du kan anmäla meddelanden och användare direkt från chatten eller profilen, och blockera användare direkt.\n\n4. Radering av konto: Du kan radera ditt konto och all tillhörande data när som helst via Inställningar → Radera konto.",
    ),
    "terms_and_conditions": MessageLookupByLibrary.simpleMessage("Villkor"),
    "terms_of_use": MessageLookupByLibrary.simpleMessage("Användarvillkor"),
    "thank_you": MessageLookupByLibrary.simpleMessage("Tack för din tid"),
    "thanks_for_time": MessageLookupByLibrary.simpleMessage("Tack för din tid"),
    "third_step": MessageLookupByLibrary.simpleMessage("Tredje steget"),
    "tiktok": MessageLookupByLibrary.simpleMessage("TikTok"),
    "time": MessageLookupByLibrary.simpleMessage("Tid"),
    "timeAgo": m21,
    "timeAgoDay": m22,
    "timeAgoHour": m23,
    "timeAgoMinute": m24,
    "tires_and_wheels": MessageLookupByLibrary.simpleMessage("Däck och hjul"),
    "tires_wheels": MessageLookupByLibrary.simpleMessage("Däck & Hjul"),
    "total": MessageLookupByLibrary.simpleMessage("Totalt"),
    "totalCost": MessageLookupByLibrary.simpleMessage("Total kostnad"),
    "totalVat": MessageLookupByLibrary.simpleMessage("Totalt (moms)"),
    "total_cost": MessageLookupByLibrary.simpleMessage("Total kostnad"),
    "total_service_cost": MessageLookupByLibrary.simpleMessage(
      "Total tjänstkostnad",
    ),
    "total_service_cost_with_vat": MessageLookupByLibrary.simpleMessage(
      "Total tjänstkostnad (med moms)",
    ),
    "track_order": MessageLookupByLibrary.simpleMessage("Spåra order"),
    "trade": MessageLookupByLibrary.simpleMessage("Handel"),
    "trashCollection": MessageLookupByLibrary.simpleMessage("Soporhämtning"),
    "tryAgain": MessageLookupByLibrary.simpleMessage("Försök igen"),
    "turnOffCamera": MessageLookupByLibrary.simpleMessage("Stäng av kamera"),
    "turnOffSpeaker": MessageLookupByLibrary.simpleMessage(
      "Stäng av högtalare",
    ),
    "turnOnCamera": MessageLookupByLibrary.simpleMessage("Sätt på kamera"),
    "turnOnSpeaker": MessageLookupByLibrary.simpleMessage("Sätt på högtalare"),
    "twitter": MessageLookupByLibrary.simpleMessage("Twitter"),
    "typeAMessage": MessageLookupByLibrary.simpleMessage(
      "Skriv ett meddelande...",
    ),
    "ugcPolicySummary": MessageLookupByLibrary.simpleMessage(
      "SnapCalls tillämpar en strikt nolltolerans mot stötande, kränkande eller skadligt innehåll. Användare som bryter mot reglerna stängs av omedelbart.",
    ),
    "ugcPolicyTitle": MessageLookupByLibrary.simpleMessage(
      "Användarinnehåll & Nolltoleranspolicy (Apple-riktlinje 1.2)",
    ),
    "un_known": MessageLookupByLibrary.simpleMessage("Okänd"),
    "unblockUser": MessageLookupByLibrary.simpleMessage("Avblockera"),
    "unknownName": MessageLookupByLibrary.simpleMessage("Okänt namn"),
    "unknownValue": MessageLookupByLibrary.simpleMessage("Okänt"),
    "unmuteAudio": MessageLookupByLibrary.simpleMessage("Slå på mikrofon"),
    "unreadNotifications": MessageLookupByLibrary.simpleMessage(
      "Olästa aviseringar",
    ),
    "updateAd": MessageLookupByLibrary.simpleMessage("Uppdatera annons"),
    "updateProfile": MessageLookupByLibrary.simpleMessage("Uppdatera profil"),
    "updates": MessageLookupByLibrary.simpleMessage("Uppdateringar"),
    "used": MessageLookupByLibrary.simpleMessage("Begagnad"),
    "userBlocked": m25,
    "userNamePlaceholder": MessageLookupByLibrary.simpleMessage("Användarnamn"),
    "userUnblocked": m26,
    "very_good": MessageLookupByLibrary.simpleMessage("Mycket bra"),
    "video": MessageLookupByLibrary.simpleMessage("Video"),
    "viewAll": MessageLookupByLibrary.simpleMessage("Visa alla"),
    "voiceCall": MessageLookupByLibrary.simpleMessage("Röstsamtal"),
    "waitingForAnswer": MessageLookupByLibrary.simpleMessage("Väntar på svar"),
    "walkInCloset": MessageLookupByLibrary.simpleMessage("Walk-in garderob"),
    "walkingJoggingTrails": MessageLookupByLibrary.simpleMessage(
      "Promenad/Joggingstråk",
    ),
    "warning": MessageLookupByLibrary.simpleMessage("Varning"),
    "waterEfficientFixtures": MessageLookupByLibrary.simpleMessage(
      "Vatteneffektiva armaturer",
    ),
    "waterSupply": MessageLookupByLibrary.simpleMessage("Vattenförsörjning"),
    "welcome": MessageLookupByLibrary.simpleMessage("Välkomna,"),
    "welcomeToCarak": MessageLookupByLibrary.simpleMessage(
      "Välkommen till Carak",
    ),
    "whatsapp": MessageLookupByLibrary.simpleMessage("Whatsapp"),
    "whatsappChat": MessageLookupByLibrary.simpleMessage("Whatsapp-chatt"),
    "whatsappMessage": m27,
    "wheelchairAccessibility": MessageLookupByLibrary.simpleMessage(
      "Rullstolsanpassning",
    ),
    "whereIsTheLocation": MessageLookupByLibrary.simpleMessage(
      "Var är <a>platsen</a>?",
    ),
    "whyDoYouWantToDeleteThisAd": MessageLookupByLibrary.simpleMessage(
      "Varför vill du ta bort denna annons?",
    ),
    "writeInSimpleArabic": MessageLookupByLibrary.simpleMessage(
      "Skriv på enkelt och tydligt arabiska",
    ),
    "yes": MessageLookupByLibrary.simpleMessage("Ja"),
    "youBlockedThisUser": MessageLookupByLibrary.simpleMessage(
      "Du har blockerat den här användaren. Avblockera för att ringa eller skriva.",
    ),
    "youHaveANewNotification": MessageLookupByLibrary.simpleMessage(
      "Du har en ny avisering",
    ),
    "youHaveNoNotificationsYet": MessageLookupByLibrary.simpleMessage(
      "Du har inga notifikationer ännu",
    ),
    "yourCarBrokeDown": MessageLookupByLibrary.simpleMessage(
      "Blev din bil trasig? Oroa dig inte, vi tar dig dit",
    ),
    "yourPropertyHasBeenSuccessfullyAdded":
        MessageLookupByLibrary.simpleMessage("Din fastighet har lagts till"),
    "youtube": MessageLookupByLibrary.simpleMessage("YouTube"),
  };
}
