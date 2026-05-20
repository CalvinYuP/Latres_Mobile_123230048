import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/auth_controller.dart';
import '../core_utils.dart';

class ProfilePage extends StatelessWidget {
  ProfilePage({super.key});
  

  final AuthController authController = Get.put(AuthController());
  // ------------------------------

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profil')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(30.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const CircleAvatar(radius: 60, backgroundColor: AppColors.cardColor, child: Icon(Icons.person, size: 80, color: AppColors.textGrey)),
              const SizedBox(height: 20),
              Obx(() => Text(authController.currentUsername.value, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white))),
              const SizedBox(height: 30),
              Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(color: AppColors.cardColor, borderRadius: BorderRadius.circular(10)),
                child: const Text(
                  "Kesan & Pesan Praktikum:\n\nSelama Praktikum TPM ini sangat seru, belajar hal baru, bikin aplikasi mobile pake flutter, bisa install di hp seruu deh. Aslab membimbing dengan sangat baik selama proses pembelajaran praktikum. Semoga di responsi dan project akhir nanti bisa mendapatkan hasil yang maksimal!",
                  textAlign: TextAlign.center, style: TextStyle(color: Colors.grey, height: 1.5),
                ),
              ),
              const SizedBox(height: 40),
              SizedBox(
                width: double.infinity, height: 50,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30))),
                  icon: const Icon(Icons.logout, color: Colors.white),
                  label: const Text('Logout', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
                  onPressed: () => authController.logout(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}