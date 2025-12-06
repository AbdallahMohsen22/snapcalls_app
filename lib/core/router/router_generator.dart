import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:snapcalls_app/core/core.dart';
import 'package:snapcalls_app/features/auth/login/presentation/views/login_view.dart';
import 'package:snapcalls_app/features/auth/otp_verification/presentation/views/otp_verification.dart';
import 'package:snapcalls_app/features/booking/ui/views/first_booking_view.dart';
import 'package:snapcalls_app/features/booking/ui/views/second_step_booking_view.dart';
import 'package:snapcalls_app/features/booking/ui/views/third_step_booking_view.dart';
import 'package:snapcalls_app/features/cart/ui/views/cart_view.dart';
import 'package:snapcalls_app/features/main/settings/presentation/views/about_app_view.dart';
import 'package:snapcalls_app/features/main/settings/presentation/views/privacy_policy_view.dart';
import 'package:snapcalls_app/features/main/settings/presentation/views/technical_support_view.dart';
import 'package:snapcalls_app/features/nav_bar/nav_bar.dart';
import 'package:snapcalls_app/features/onboarding/presentation/views/onboarding_view.dart';
import 'package:snapcalls_app/features/order_details/ui/views/order_details_view.dart';
import 'package:universal_platform/universal_platform.dart';

GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

class AppRouters {
  static Route? routeGenerator(RouteSettings settings) {
    final isIOS = UniversalPlatform.isIOS;
    // final uri = Uri.parse(settings.name!);
    // String productId = "0";

    // if (uri.pathSegments.length == 2 && uri.pathSegments[0] == 'product') {
    //   productId = uri.pathSegments[1];
    // }
    // if (productPageRoute + productId == settings.name) {
    //   navigatorKey.currentState!.context.pushNamed(unitDetailsPageRoute,
    //       arguments: UnitDetailsArgs(
    //           unitDetails: UnitDetailsEntity(id: int.parse(productId))));
    //   logI('Deep link received for product ID: $productId');
    // }
    switch (settings.name) {
      case onBoardingRoute:
        return _buildRoute(const OnboardingView(), isIOS, settings);


      case loginPageRoute:
        return _buildRoute(
          const LoginView(),
          isIOS,
          settings,
        );

        case otpPageRoute:
        return _buildRoute(
          const OtpVerification(),
          isIOS,
          settings,
        );


      case bottomNavBarPageRoute:
        return _buildRoute(const NavBar(), isIOS, settings);

      case cartPageRoute:
        return _buildRoute(const CartView(), isIOS, settings);

      case firstBookingPageRoute:
        return _buildRoute(const FirstStepBookingView(), isIOS, settings);
      case secondBookingPageRoute:
        return _buildRoute(const SecondStepBookingView(), isIOS, settings);
      case thirdBookingPageRoute:
        return _buildRoute(const ThirdStepBookingView(), isIOS, settings);
      case technicalSupportPageRoute:
        return _buildRoute(const TechnicalSupportView(), isIOS, settings);
      case privacyPolicyPageRoute:
        return _buildRoute(const PrivacyPolicyView(), isIOS, settings);
      case aboutAppPageRoute:
        return _buildRoute(const AboutAppView(), isIOS, settings);
      case orderDetailsPageRoute:
        return _buildRoute(const OrderDetailsView(), isIOS, settings);

      default:
        return null;
    }
  }

  static Route<dynamic> _buildRoute(
    Widget widget,
    bool isIOS,
    RouteSettings settings,
  ) {
    return isIOS
        ? CupertinoPageRoute(
            builder: (BuildContext context) => widget,
            settings: settings,
          )
        : MaterialPageRoute(
            builder: (BuildContext context) => widget,
            settings: settings,
          );
  }
}
