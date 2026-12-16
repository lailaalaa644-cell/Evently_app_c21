import 'package:evently_app_c21/core/config/routing/app_routing_name.dart';
import 'package:evently_app_c21/modules/add_event/add_event_view.dart';
import 'package:evently_app_c21/modules/edit_event/edit_event.dart';
import 'package:evently_app_c21/modules/event_details/event_details.dart';
import 'package:evently_app_c21/modules/forget_password/forget_password_view.dart';
import 'package:evently_app_c21/modules/layout/pages/layout_view.dart';
import 'package:evently_app_c21/modules/on_boarding/screens/first_onBording_v.dart';
import 'package:evently_app_c21/modules/on_boarding/screens/onBording_v.dart';

import 'package:evently_app_c21/modules/sign_in/sign_in_view.dart';
import 'package:evently_app_c21/modules/sign_up/sign_up_view.dart';
import 'package:evently_app_c21/modules/splash/splash_view.dart';
import 'package:material_ui/material_ui.dart';

abstract class AppRouter {
  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutingNames.initial:
        return MaterialPageRoute(
          builder: (context) => const SplashView(),
          settings: settings,
        );

      case AppRoutingNames.firstOnBoarding:
        return MaterialPageRoute(
          builder: (context) => FirstOnbordingV(),
          settings: settings,
        );
      case AppRoutingNames.onBoarding:
        return MaterialPageRoute(
          builder: (context) => OnbordingV(),
          settings: settings,
        );
      case AppRoutingNames.login:
        return MaterialPageRoute(
          builder: (context) => SignInView(),
          settings: settings,
        );

      case AppRoutingNames.register:
        return MaterialPageRoute(
          builder: (context) => SignUpView(),
          settings: settings,
        );

      case AppRoutingNames.forgotPassword:
        return MaterialPageRoute(
          builder: (context) => ForgetPasswordView(),
          settings: settings,
        );

      case AppRoutingNames.layout:
        return MaterialPageRoute(
          builder: (context) => LayoutView(),
          settings: settings,
        );

      case AppRoutingNames.addEvents:
        return MaterialPageRoute(
          builder: (context) =>  AddEventView(),
          settings: settings,
        );
 case AppRoutingNames.editEvent:
        return MaterialPageRoute(
          builder: (context) =>  EditEvent(),
          settings: settings,
        );
        case AppRoutingNames.eventdetails:
        return MaterialPageRoute(
          builder: (context) => EventDetails(),
          settings: settings,
        );
      default:
        return MaterialPageRoute(
          builder: (context) => SplashView(),
          settings: settings,
        );
    }
  }
}
