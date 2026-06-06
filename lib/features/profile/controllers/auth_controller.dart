import 'package:get/get.dart';

class AuthController extends GetxController {
  final RxBool isLoggedIn = false.obs;
  final RxString userName = ''.obs;
  final RxString userEmail = ''.obs;

  void login(String email, String password) {
    if (email.isNotEmpty && password.isNotEmpty) {
      isLoggedIn.value = true;
      userEmail.value = email;
      userName.value = email.split('@').first;
    }
  }

  void logout() {
    isLoggedIn.value = false;
    userName.value = '';
    userEmail.value = '';
    
    // Clear bookmarks on logout if desired
    // final jobController = Get.find<JobController>();
    // jobController.bookmarkedSlugs.clear();
  }
}
