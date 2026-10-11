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
  // Expected VoIP payload: the same fields as the FCM `incoming_call` data
  // message (session_id, caller_name, caller_avatar, caller_phone,
  // call_type), flat or nested under "data". The backend must send this as
  // an APNs VoIP push (topic `com.coddive.snapcalls.voip`) to the token
  // saved via `save-voip-token`.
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

    // Accept the fields either at the top level or nested under "data"
    // (both shapes are common for APNs VoIP payloads), and ids as either
    // numbers or strings - reading them only as String silently dropped
    // numeric ids, so Accept/Decline could never reach the API.
    var data = payload.dictionaryPayload
    if let nested = data["data"] as? [AnyHashable: Any] {
      data.merge(nested) { _, new in new }
    }
    func string(_ key: String) -> String? {
      if let value = data[key] as? String, !value.isEmpty { return value }
      if let value = data[key] as? NSNumber { return value.stringValue }
      return nil
    }

    // Same keys as the confirmed FCM `incoming_call` payload.
    let sessionId = string("session_id") ?? string("call_id") ?? string("id") ?? ""
    let callerName = string("caller_name") ?? "Snap Calls"
    let callerHandle = string("caller_phone") ?? callerName
    let callerAvatar = string("caller_avatar")
    let isVideo = (string("call_type") ?? string("type")) == "video"

    let callData = flutter_callkit_incoming.Data(
      id: string("uuid") ?? UUID().uuidString,
      nameCaller: callerName,
      handle: callerHandle,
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
