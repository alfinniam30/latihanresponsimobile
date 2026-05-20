import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../views/character_view.dart';
import '../views/login_view.dart';

class AuthController extends GetxController {

  void login(String username, String password) async {

    if (username == "admin" && password == "admin") {

      SharedPreferences prefs =
          await SharedPreferences.getInstance();

      await prefs.setBool("login", true);

      Get.snackbar(
        "Success",
        "Login berhasil",
      );

      Get.offAll(() => CharacterView());

    } else {

      Get.snackbar(
        "Error",
        "Username / password salah",
      );
    }
  }

  void logout() async {

    SharedPreferences prefs =
        await SharedPreferences.getInstance();

    await prefs.clear();

    Get.offAll(() => LoginView());

    Get.snackbar(
      "Logout",
      "Berhasil logout",
    );
  }
}