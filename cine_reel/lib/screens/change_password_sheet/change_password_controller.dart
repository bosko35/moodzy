import 'package:cine_reel/common/controllers/base_controller.dart';
import 'package:cine_reel/common/managers/loggers.dart';
import 'package:cine_reel/common/managers/session_manager.dart';
import 'package:cine_reel/localization/languages.dart';
import 'package:cine_reel/models/user_model/user_model.dart';
import 'package:firebase_auth/firebase_auth.dart' hide User;
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class ChangePasswordController extends BaseController {
  User? user = SessionManager.shared.getUser();

  TextEditingController oldPasswordTextController = TextEditingController();
  TextEditingController newPasswordTextController = TextEditingController();
  TextEditingController confirmPasswordTextController = TextEditingController();

  void changeThePassword() async {
    if (newPasswordTextController.text == oldPasswordTextController.text) {
      showSnackBar(LKeys.oldAndNewPasswordsAreSame, type: SnackBarType.error, shouldUseGet: true);
      return;
    }
    if (newPasswordTextController.text != confirmPasswordTextController.text) {
      showSnackBar(LKeys.passwordMismatched, type: SnackBarType.error, shouldUseGet: true);
      return;
    }
    try {
      startLoading();
      final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: user?.identity ?? '',
        password: oldPasswordTextController.text,
      );
      await credential.user?.updatePassword(newPasswordTextController.text);
      stopLoading();
      await Future.delayed(Duration(milliseconds: 100));
      Get.back();
      await Future.delayed(Duration(milliseconds: 100));
      showSnackBar(LKeys.passwordChangedSuccessfully.tr, type: SnackBarType.success, shouldUseGet: true);
    } on FirebaseAuthException catch (e) {
      stopLoading();
      Loggers.error(e.message ?? '');
      showSnackBar(LKeys.oldPasswordIsIncorrect.tr, type: SnackBarType.error, shouldUseGet: true);
    } catch (e) {
      Loggers.error(e);
    } finally {
      stopLoading();
    }
  }
}
