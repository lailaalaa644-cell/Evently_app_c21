import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently_app_c21/core/config/routing/app_routing_name.dart';
import 'package:evently_app_c21/core/config/theme/app_colors.dart';
import 'package:evently_app_c21/core/extension/padding_ext.dart';
import 'package:evently_app_c21/core/firebase_utils/firebase_auth_service.dart';
import 'package:evently_app_c21/core/gen/assets.gen.dart';
import 'package:evently_app_c21/core/utils/shared_pref_storge_utils.dart';
import 'package:evently_app_c21/core/widgets/app_button_widget.dart';
import 'package:evently_app_c21/core/widgets/app_text_form_field.dart';
import 'package:evently_app_c21/main.dart';
import 'package:evently_app_c21/models/auth_data_request.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';

class SignInView extends StatefulWidget {
  const SignInView({super.key});

  @override
  State<SignInView> createState() => _SignInViewState();
}

class _SignInViewState extends State<SignInView> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();


Future<UserCredential?> signInWithGoogle() async {
      await GoogleSignIn().signOut();
  final googleUser = await GoogleSignIn().signIn();
  if (googleUser == null) return null;

  final googleAuth = await googleUser.authentication;
  final credential = GoogleAuthProvider.credential(
    accessToken: googleAuth.accessToken,
    idToken: googleAuth.idToken,
  );
  return FirebaseAuth.instance.signInWithCredential(credential);
}

Future<void> handleGoogleSignIn() async {
  try {
    debugPrint('1. Starting Google Sign-In');

    final result = await signInWithGoogle();
    if (result == null) {
      debugPrint('Google Sign-In cancelled');
      return;
    }

    debugPrint('2. Firebase Auth success');
    debugPrint('UID: ${result.user?.uid}');

    final uid = result.user!.uid;

    debugPrint('3. Checking Firestore...');

    final doc = await FirebaseFirestore.instance
        .collection('users')
        .doc(uid)
        .get(const GetOptions(source: Source.server));

    debugPrint('4. Firestore success: ${doc.exists}');

    if (!doc.exists) {
      await FirebaseAuth.instance.signOut();
      await GoogleSignIn().signOut();

      EasyLoading.showError(
        "Account not found. Please sign up first.",
      );
      return;
    }

    await SharedPrefStorgeUtils.setbool("isLogin", true);

    Navigator.pushNamedAndRemoveUntil(
      context,
      AppRoutingNames.layout,
      (_) => false,
    );

  } catch (e, st) {
    debugPrint('Google sign-in error: $e');
    debugPrint('$st');

    EasyLoading.showError("Login failed. Please try again.");
  }
}

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: Assets.images.eventlyLogo.image(width: 145)),
      body: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            spacing: 24,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(height: 30),
              Text(
                "Login to your account",
                style: theme.textTheme.headlineSmall,
              ),
              Column(
                spacing: 16,
                children: [
                  AppTextFormField(
                    controller: _emailController,
                    maxLines: 1,
                    hintText: "Enter your email",
                    prefixIcon: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Assets.icons.smsIcn.svg(),
                    ),
                  ),
                  AppTextFormField(
                    controller: _passwordController,
                    isPassword: true,
                    maxLines: 1,
                    hintText: "Enter your password",
                    prefixIcon: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Assets.icons.lockIcn.svg(),
                    ),
                  ),
                ],
              ),
              GestureDetector(
                onTap: () {
                  Navigator.pushNamed(context, AppRoutingNames.forgotPassword);
                },
                child: Text(
                  "Forget Password? ",
                  textAlign: TextAlign.end,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: AppColors.primary,
                    decoration: TextDecoration.underline,
                    decorationThickness: 2,
                    decorationColor: AppColors.primary,
                  ),
                ),
              ),
              SizedBox(height: 24),
              AppButtonWidget(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    final data = AuthDataRequest(
                      email: _emailController.text,
                      password: _passwordController.text,
                    );

                    EasyLoading.show();
                    FirebaseAuthService.signIn(data).then((value) {
                      EasyLoading.dismiss();
                      if (value) {
                        /// userRole = Manager
                        ///
                        navigatorKey.currentState!.pushNamedAndRemoveUntil(
                          AppRoutingNames.layout,
                          (route) => false,
                        );
                      }
                    });
                  }
                },
                child: Text(
                  "Login",
                  style: theme.textTheme.titleLarge?.copyWith(
                    color: AppColors.white,
                  ),
                ),
              ),
              SizedBox(height: 12),
              RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: "Don’t have an account ? ",
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: AppColors.mainText,
                      ),
                    ),
                    WidgetSpan(
                      child: Bounceable(
                        onTap: () {
                          Navigator.pushNamed(
                            context,
                            AppRoutingNames.register,
                          );
                        },
                        child: Text(
                          "Signup",
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: AppColors.primary,
                            decoration: TextDecoration.underline,
                            decorationThickness: 2,
                            decorationColor: AppColors.primary,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 12),
              Row(
                spacing: 10,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(child: Divider(color: AppColors.stroke)),
                  Text(
                    "OR",
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: AppColors.primary,
                    ),
                  ),
                  Expanded(child: Divider(color: AppColors.stroke)),
                ],
              ),
              SizedBox(height: 12),
              AppButtonWidget(
                backgroundColor: AppColors.white,
                onPressed: handleGoogleSignIn,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  spacing: 8,
                  children: [
                    Assets.icons.googleIcn.image(width: 24, height: 24),
                    Text(
                      "Login with Google",
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ).setHorizontalPadding(context, 20, enableMediaQuery: false),
        ),
      ),
    );
  }
}
