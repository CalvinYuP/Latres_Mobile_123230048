import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../views/main_navigation.dart';
import '../views/login_page.dart';
import '../core_utils.dart';

class AuthController extends GetxController {
  var isLoading = false.obs;
  var currentUsername = ''.obs;

  @override
  void onInit() {
    super.onInit();
    loadUsername();
  }

  void loadUsername() async {
    final prefs = await SharedPreferences.getInstance();
    currentUsername.value = prefs.getString('username') ?? 'User';
  }

  Future<void> login(String username, String password) async {
    if (username.isEmpty || password.isEmpty) {
      // Menggunakan AppColors.textWhite dari core_utils
      Get.snackbar('Error', 'Username dan Password wajib diisi!', colorText: AppColors.textWhite);
      return;
    }
    
    isLoading.value = true;
    await Future.delayed(const Duration(seconds: 1));
    
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('username', username);
    currentUsername.value = username;
    
    isLoading.value = false;
    Get.offAll(() => const MainNavigation());
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('username');
    Get.offAll(() => LoginPage());
  }
}