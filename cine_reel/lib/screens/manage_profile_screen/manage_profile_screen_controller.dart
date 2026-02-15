import 'package:cine_reel/common/api_services/user_service.dart';
import 'package:cine_reel/common/controllers/base_controller.dart';
import 'package:cine_reel/common/managers/session_manager.dart';
import 'package:cine_reel/localization/languages.dart';
import 'package:cine_reel/models/user_model/user_model.dart';
import 'package:cine_reel/screens/change_password_sheet/change_password_sheet.dart';
import 'package:firebase_auth/firebase_auth.dart' as firebase;
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class ManageProfileScreenController extends BaseController {
  User? user = SessionManager.shared.getUser();
  TextEditingController fullnameTextController = TextEditingController();
  Rx<XFile?> selectedImage = Rx(null);

  @override
  void onReady() {
    fullnameTextController.text = user?.fullname ?? '';
    super.onReady();
  }

  void chooseImage() async {
    XFile? newFile = await ImagePicker().pickImage(source: ImageSource.gallery);

    if (newFile != null) {
      selectedImage.value = newFile;
    }
  }

  void editProfile() async {
    var fullname = fullnameTextController.text;
    if (fullname.isEmpty) {
      showSnackBar(LKeys.fullnameCanNotBeEmpty, type: SnackBarType.error);
      return;
    }
    startLoading();
    await UserService.shared.editProfile(fullname: fullname, profileImage: selectedImage.value);
    stopLoading();
    showSnackBar(LKeys.profileEditedSuccessfully);
    Get.back();
  }

  void showDeleteAccountSheet() {
    showConfirmSheet(
      title: LKeys.deleteAccount,
      desc: LKeys.deleteAccountDesc,
      buttonTitle: LKeys.submit,
      onTap: deleteAccount,
    );
  }

  void deleteAccount() async {
    startLoading();
    await UserService.shared.deleteAccount();
    stopLoading();
    clearSession();

    firebase.User? firebaseUser = firebase.FirebaseAuth.instance.currentUser;
    firebaseUser?.delete();
  }

  void openChangePasswordSheet() {
    Get.bottomSheet(ChangePasswordSheet(), isScrollControlled: true, ignoreSafeArea: false);
  }
}
