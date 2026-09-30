import UIKit
import Flutter
import FirebaseCore
import PushKit
import CallKit
import AVFAudio
import flutter_callkit_incoming

@main
@objc class AppDelegate: FlutterAppDelegate, PKPushRegistryDelegate, CallkitIncomingAppDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    FirebaseApp.configure()
    GeneratedPluginRegistrant.register(with: self)

    // VoIP push registration - required for the app to be woken (even if
    // fully killed) when someone calls, and to report that call to CallKit
    // as Apple mandates for any app using PushKit VoIP pushes.
    let voipRegistry = PKPushRegistry(queue: DispatchQueue.main)
    voipRegistry.delegate = self
    voipRegistry.desiredPushTypes = [PKPushType.voIP]

    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  // MARK: - PKPushRegistryDelegate

  func pushRegistry(_ registry: PKPushRegistry, didUpdate credentials: PKPushCredentials, for type: PKPushType) {
    let deviceToken = credentials.token.map { String(format: "%02x", $0) }.joined()
    // Forwarded to Dart via FlutterCallkitIncoming's
    // DID_UPDATE_DEVICE_PUSH_TOKEN_VOIP event (see material_app.dart),
    // which reads it back with getDevicePushTokenVoIP() and sends it to
    // the backend - see VoipTokenService (placeholder endpoint, needs
    // backend support to actually reach the server).
    SwiftFlutterCallkitIncomingPlugin.sharedInstance?.setDevicePushTokenVoIP(deviceToken)
  }

  func pushRegistry(_ registry: PKPushRegistry, didInvalidatePushTokenFor type: PKPushType) {
    SwiftFlutterCallkitIncomingPlugin.sharedInstance?.setDevicePushTokenVoIP("")
  }

  // Called by iOS when a VoIP push arrives - including while the app is
  // fully killed, in which case iOS launches the process specifically to
  // run this. MUST call showCallkitIncoming (or completion()) promptly, or
  // iOS can penalize/kill the app for not reporting the call to CallKit.
  //
  // Payload field names are a best guess mirroring the FCM data-message
  // shape this app's backend already sends for `action: 'incoming_call'`
  // (see fcm_service.dart) - confirm the real VoIP push payload with the
  // backend once they implement it, and adjust the keys read below if they
  // differ.
  func pushRegistry(
    _ registry: PKPushRegistry,
    didReceiveIncomingPushWith payload: PKPushPayload,
    for type: PKPushType,
    completion: @escaping () -> Void
  ) {
    guard type == .voIP else {
      completion()
      return
    }

    let data = payload.dictionaryPayload
    let sessionId = (data["session_id"] as? String) ?? (data["id"] as? String) ?? ""
    let callerName = (data["caller_name"] as? String) ?? "Unknown"
    let callerAvatar = data["caller_avatar"] as? String
    let callType = (data["call_type"] as? String) ?? "audio"
    let isVideo = callType == "video"

    let callData = flutter_callkit_incoming.Data(
      id: UUID().uuidString,
      nameCaller: callerName,
      handle: callerName,
      type: isVideo ? 1 : 0
    )
    callData.extra = ["sessionId": sessionId]
    if let callerAvatar = callerAvatar {
      callData.avatar = callerAvatar
    }
    callData.duration = 45000

    SwiftFlutterCallkitIncomingPlugin.sharedInstance?.showCallkitIncoming(callData, fromPushKit: true) {
      completion()
    }
  }

  // MARK: - CallkitIncomingAppDelegate
  //
  // These just acknowledge the action to CallKit (action.fulfill()); the
  // actual answer/decline/end API calls are made from Dart, via the
  // FlutterCallkitIncoming.onEvent listener in material_app.dart, once the
  // (possibly freshly-launched) Flutter engine is running. This avoids
  // duplicating this app's authenticated Dio/API stack in native Swift.

  func onAccept(_ call: Call, _ action: CXAnswerCallAction) {
    action.fulfill()
  }

  func onDecline(_ call: Call, _ action: CXEndCallAction) {
    action.fulfill()
  }

  func onEnd(_ call: Call, _ action: CXEndCallAction) {
    action.fulfill()
  }

  func onTimeOut(_ call: Call) {}

  func didActivateAudioSession(_ audioSession: AVAudioSession) {}

  func didDeactivateAudioSession(_ audioSession: AVAudioSession) {}

  func providerDidReset() {}
}
