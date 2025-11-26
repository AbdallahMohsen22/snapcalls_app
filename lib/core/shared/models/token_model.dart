enum TokenStatus {
  none,
  awaitingRelease,
  cancelled,
  active;

  factory TokenStatus.fromMap(String status) {
    switch (status) {
      case 'awaitingRelease':
        return TokenStatus.awaitingRelease;
      case 'cancelled':
        return TokenStatus.cancelled;
      case 'active':
        return TokenStatus.active;
      default:
        return TokenStatus.none;
    }
  }
}

abstract class IntegrationToken {

  IntegrationToken({
    required this.status,
  });

  factory IntegrationToken.fromMap(Map<String, dynamic> data) {
    final status = TokenStatus.fromMap(data['status'] as String);

    switch (status) {
      case TokenStatus.awaitingRelease:
        return AwaitingReleaseToken();
      case TokenStatus.active:
        return ActiveToken(token: data['token'] as String);
      case TokenStatus.cancelled:
        return CancelledToken();
      default:
        return NoneToken();
    }
  }
  final TokenStatus status;
}

class NoneToken extends IntegrationToken {
  NoneToken() : super(status: TokenStatus.none);
}

class AwaitingReleaseToken extends IntegrationToken {
  AwaitingReleaseToken() : super(status: TokenStatus.awaitingRelease);
}

class CancelledToken extends IntegrationToken {
  CancelledToken() : super(status: TokenStatus.cancelled);
}

class ActiveToken extends IntegrationToken {

  ActiveToken({required this.token}) : super(status: TokenStatus.active);
  final String token;
}
