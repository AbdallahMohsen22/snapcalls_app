import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:permission_handler/permission_handler.dart';

/// Asks Android to exempt the app from battery optimization.
///
/// Several OEM Android skins (ColorOS/Oppo, MIUI/Xiaomi, etc. - the exact
/// kind of device this app was tested on) aggressively kill or throttle
/// background processes, which can prevent the FCM background handler from
/// running at all and stop incoming calls from ringing when the app isn't
/// in the foreground. This is a one-time, best-effort request - if the user
/// declines, background calling still mostly works via the FCM service's
/// full-screen-intent notification, just less reliably on restrictive OEMs.
class BatteryOptimizationService {
  BatteryOptimizationService._();

  static Future<void> requestExemption() async {
    if (!Platform.isAndroid) return;

    try {
      final status = await Permission.ignoreBatteryOptimizations.status;
      if (status.isGranted) return;
      await Permission.ignoreBatteryOptimizations.request();
    } catch (e) {
      debugPrint(
        "⚠️ BatteryOptimizationService: could not request exemption: $e",
      );
    }
  }
}
