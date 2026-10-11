import 'package:snapcalls_app/core/core.dart';
import 'package:url_launcher/url_launcher.dart';

class IntentUtils {
  static Future<bool> openBrowserURL({
    required String url,
    bool inApp = false,
  }) async {
    final uri = Uri.parse(url);

    if (await canLaunchUrl(uri)) {
      logI("Url can be launched");
      return launchUrl(
        uri,
        mode: inApp
            ? LaunchMode
                  .inAppWebView // Opens the URL in an in-app WebView
            : LaunchMode.externalApplication, // Opens the URL in the browser
      );
    }
    return false;
  }

  static Future<void> makePhoneCall(String phoneNumber) async {
    /*bool hasCallSupport = false;

    canLaunchUrl(Uri(scheme: 'tel', path: '123')).then((bool result) {
        hasCallSupport = result;
    });

    logI("Has call support: $hasCallSupport");

    if (hasCallSupport) {
      final Uri launchUri = Uri(
        scheme: 'tel',
        path: phoneNumber,
      );
      await launchUrl(launchUri);
    }*/

    final launchUri = Uri(scheme: 'tel', path: phoneNumber);
    await launchUrl(launchUri);
  }
}
