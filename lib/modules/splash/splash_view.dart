import 'package:evently_app_c21/core/config/routing/app_routing_name.dart';
import 'package:evently_app_c21/core/gen/assets.gen.dart';
import 'package:evently_app_c21/core/utils/shared_pref_storge_utils.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'package:material_ui/material_ui.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
 @override
void initState() {
  super.initState();
  _navigate();
}

Future<void> _navigate() async {
  await Future.delayed(const Duration(seconds: 3));
  final isFirstTime = await SharedPrefStorgeUtils.getbool("isFirstTime");

  final user = FirebaseAuth.instance.currentUser;

  final String route = isFirstTime
      ? AppRoutingNames.firstOnBoarding
      : user != null
          ? AppRoutingNames.layout
          : AppRoutingNames.login;

  Navigator.of(context).pushNamedAndRemoveUntil(route, (_) => false);
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        alignment: Alignment.center,
        padding: EdgeInsets.symmetric(horizontal: 35),
        child: Assets.images.eventlyLogo.image(),
      ),
    );
  }
}
