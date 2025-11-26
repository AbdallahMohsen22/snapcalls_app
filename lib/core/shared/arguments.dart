class AuthArgs {

  AuthArgs({required this.email, this.fromLogin,this.otp,});
  final String email;
  final bool? fromLogin;
  final String? otp;
}

class BottomNavBarArgs {

  BottomNavBarArgs({required this.index});
  final int index;
}
