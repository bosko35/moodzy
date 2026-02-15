import 'dart:convert';
import 'dart:io';

import 'package:cine_reel/common/api_services/common_service.dart';

import 'package:cine_reel/common/api_services/user_service.dart';
import 'package:cine_reel/common/controllers/base_controller.dart';
import 'package:cine_reel/common/managers/firebase_notification_manager.dart';
import 'package:cine_reel/common/managers/loggers.dart';
import 'package:cine_reel/common/managers/session_manager.dart';
import 'package:cine_reel/common/managers/subscription_manager.dart';
import 'package:cine_reel/localization/languages.dart';
import 'package:cine_reel/models/enums.dart';
import 'package:cine_reel/models/user_model/user_model.dart' hide User;
import 'package:cine_reel/screens/block_by_admin_screen/block_by_admin_screen.dart';
import 'package:cine_reel/screens/dashboard_screen/dashboard_screen.dart';
import 'package:cine_reel/screens/wallet_screen/wallet_controller.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';

class LoginController extends BaseController {
  TextEditingController emailController = TextEditingController();
  TextEditingController fullNameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();

  // final FirebaseAuth _auth = FirebaseAuth.instance;
  FirebaseAuth get _auth => FirebaseAuth.instance;

  @override
  onInit() {
    // FirebaseNotificationManager.shared.init(); // Disable for Web Debug
    super.onInit();
  }

  Future<String> getWebClientId() async {
    final jsonStr = await rootBundle.loadString('android/app/google-services.json');
    final data = json.decode(jsonStr);

    final oauthClients = data['client'][0]['oauth_client'] as List;
    final webClient = oauthClients.firstWhere((c) => c['client_type'] == 3);

    return webClient['client_id'];
  }

  void googleLogin() async {
    startLoading();

    if (Platform.isAndroid) {
      String id = await getWebClientId();
      await GoogleSignIn.instance.initialize(serverClientId: id, clientId: id);
    }

    try {
      GoogleSignInAccount? googleSignInAccount = await GoogleSignIn.instance.authenticate(scopeHint: ['email']);
      final GoogleSignInAuthentication googleAuth = googleSignInAccount.authentication;

      final credential = GoogleAuthProvider.credential(idToken: googleAuth.idToken);

      final credentials = await _auth.signInWithCredential(credential);
      //
      registerUser(user: credentials.user, loginType: LoginType.google);
    } catch (exception) {
      stopLoading();
      Loggers.error("Firebase error: ${exception.toString()}");
    }
  }

  void appleLogin() async {
    try {
      startLoading();
      final user = await _signInWithApple();
      registerUser(user: user, loginType: LoginType.apple);
    } catch (exception) {
      Loggers.error("Firebase error: ${exception.toString()}");
    } finally {
      stopLoading();
    }
  }

  Future<User?> _signInWithApple() async {
    // Request credential for the currently signed in Apple account.
    final appleCredential = await SignInWithApple.getAppleIDCredential(
      scopes: [AppleIDAuthorizationScopes.email, AppleIDAuthorizationScopes.fullName],
    );

    // Create an `OAuthCredential` from the credential returned by Apple.
    final oauthCredential = OAuthProvider(
      "apple.com",
    ).credential(idToken: appleCredential.identityToken, accessToken: appleCredential.authorizationCode);

    var authResult = await _auth.signInWithCredential(oauthCredential);

    final displayName = '${appleCredential.givenName} ${appleCredential.familyName}';

    var firebaseUser = authResult.user;

    Loggers.info(displayName);
    await firebaseUser?.updateProfile(displayName: displayName);
    await firebaseUser?.updateDisplayName(displayName);
    await firebaseUser?.reload();

    firebaseUser = FirebaseAuth.instance.currentUser;

    return firebaseUser;
  }

  Future<void> registerUser({User? user, required LoginType loginType}) async {
    startLoading();
    FirebaseNotificationManager.shared.getNotificationToken((token) async {
      UserModel model = await UserService.shared.registerUser(
        name: user?.displayName,
        email: user?.email,
        identity: user?.email ?? 'no',
        deviceToken: token,
        loginType: loginType,
        onError: () {
          stopLoading();
          Loggers.error("ERROR GET");
        },
      );
      stopLoading();
      if (model.status == true) {
        var apiUser = model.data;
        WalletController walletController = Get.find();
        if (walletController.isPurchaseConfig.value) {
          SubscriptionManager.shared.login('${apiUser?.id}');
          await SubscriptionManager.shared.restorePurchase();
        }
        SessionManager.shared.setUser(apiUser);
        SessionManager.shared.setLogin(true);

        if (apiUser?.isBlocked == 0) {
          Get.off(() => DashboardScreen());
        } else {
          Get.off(() => BlockedByAdminScreen());
        }
      } else {
        showSnackBar(model.message ?? '', type: SnackBarType.error);
      }
    });
  }

  void bypassLogin() async {
    startLoading();
    UserModel model = await UserService.shared.registerUser(
      name: "Developer Mode",
      email: "dev@moodzy.com",
      identity: "dev_mode_user",
      deviceToken: "dev_token_${DateTime.now().millisecondsSinceEpoch}",
      loginType: LoginType.email,
      onError: () {
        stopLoading();
        Loggers.error("Dev Login Error");
      },
    );
    stopLoading();
    if (model.status == true) {
      var apiUser = model.data;
      WalletController walletController = Get.find();
      if (walletController.isPurchaseConfig.value) {
        try {
          SubscriptionManager.shared.login('${apiUser?.id}');
          await SubscriptionManager.shared.restorePurchase();
        } catch (e) {
          Loggers.error("Sub manager error: $e");
        }
      }
      // Fetch global settings to get base URL
      await CommonService.shared.fetchGlobalSettings();

      SessionManager.shared.setUser(apiUser);
      SessionManager.shared.setLogin(true);

      if (apiUser?.isBlocked == 0) {
        Get.off(() => DashboardScreen());
      } else {
        Get.off(() => BlockedByAdminScreen());
      }
    } else {
      showSnackBar(model.message ?? 'Dev Login Failed', type: SnackBarType.error);
    }
  }
}

extension EmailController on LoginController {
  Future<UserCredential?> createUserWithEmailAndPassword() async {
    try {
      final credential = await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );
      return credential;
    } catch (e) {
      Loggers.error(e);
      return null;
    }
  }

  Future<void> registerMail() async {
    if (isLoading.value) return;

    if (emailController.text.trim().isEmpty ||
        passwordController.text.isEmpty ||
        confirmPasswordController.text.isEmpty) {
      showSnackBar(LKeys.fieldsRequired.tr, type: SnackBarType.error);
      return;
    }

    if (passwordController.text != confirmPasswordController.text) {
      showSnackBar(LKeys.passwordMismatched.tr, type: SnackBarType.error);
      return;
    }

    startLoading();
    try {
      final email = emailController.text.trim();
      final fullname = fullNameController.text.trim();

      final password = passwordController.text;
      UserCredential result = await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      User? user = result.user;
      await user?.updateDisplayName(fullname);
      await user?.reload();

      User? latestUser = FirebaseAuth.instance.currentUser;
      Loggers.warning(latestUser);
      if (user != null) {
        await user.sendEmailVerification();

        await UserService.shared.registerUser(
          name: latestUser?.displayName,
          email: latestUser?.email,
          identity: latestUser?.email ?? 'no',
          deviceToken: 'registered_only',
          loginType: LoginType.email,
          onError: () {
            stopLoading();
            Loggers.error("ERROR GET");
          },
        );
        stopLoading();
        showSnackBar(LKeys.pleaseVerifyToSignIn.tr, type: SnackBarType.success);
        Get.back();
      }
    } on FirebaseAuthException catch (e) {
      stopLoading();
      Loggers.error(e.message);
      showSnackBar(e.message ?? '', type: SnackBarType.error);
    } catch (e) {
      Loggers.error(e);
    } finally {
      stopLoading();
    }
  }

  void loginWithEmail() async {
    if (emailController.text.trim().isEmpty || passwordController.text.isEmpty) {
      showSnackBar(LKeys.fieldsRequired.tr, type: SnackBarType.error);
      return;
    }
    startLoading();
    try {
      final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: emailController.text,
        password: passwordController.text,
      );
      if (credential.user?.emailVerified == true) {
        Get.back();
        await registerUser(loginType: LoginType.email, user: credential.user);
      } else {
        stopLoading();
        showSnackBar(LKeys.pleaseVerifyToSignIn.tr, type: SnackBarType.error);
      }
    } on FirebaseAuthException catch (e) {
      Loggers.error(e);
      stopLoading();
      showSnackBar(e.message ?? '', type: SnackBarType.error);
    } catch (e) {
      Loggers.error(e);
    } finally {
      stopLoading();
    }
  }

  void forgotPassword() async {
    startLoading();
    try {
      await FirebaseAuth.instance.sendPasswordResetEmail(email: emailController.text);
      stopLoading();
      showSnackBar(LKeys.linkSendToReset.tr, type: SnackBarType.success);
      Get.back();
    } on FirebaseAuthException catch (e) {
      stopLoading();
      showSnackBar(e.message ?? '', type: SnackBarType.error, shouldUseGet: true);
    } catch (e) {
      Loggers.error(e);
    } finally {
      stopLoading();
    }
  }
}
