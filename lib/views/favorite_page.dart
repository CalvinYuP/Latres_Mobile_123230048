import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/favorite_controller.dart';
import '../core_utils.dart';
import 'detail_page.dart';

class FavoritePage extends StatelessWidget {
  FavoritePage({super.key});
  final FavoriteController favController = Get.put(FavoriteController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Daftar Favorit')),
      body: Obx(() {
        if (favController.favoritesList.isEmpty) return const Center(child: Text('Belum ada favorit', style: AppTextStyles.bodyText));
        
        return ListView.builder(
          itemCount: favController.favoritesList.length,
          itemBuilder: (context, index) {
            final show = favController.favoritesList[index];
            return Card(
              color: AppColors.cardColor,
              margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              child: ListTile(
                leading: ClipRRect(
                  borderRadius: BorderRadius.circular(5),
                  child: show.imageUrl.isNotEmpty 
                      ? Image.network(show.imageUrl, width: 50, fit: BoxFit.cover)
                      : const Icon(Icons.movie, color: Colors.grey),
                ),
                title: Text(show.name, style: AppTextStyles.subHeading),
                subtitle: Row(
                  children: [
                    const Icon(Icons.star, color: Colors.amber, size: 14),
                    const SizedBox(width: 4),
                    Text(show.rating.toString(), style: const TextStyle(color: Colors.amber)),
                  ],
                ),
                trailing: IconButton(
                  icon: const Icon(Icons.delete, color: AppColors.primary),
                  onPressed: () => favController.removeFavorite(show.id),
                ),
                onTap: () => Get.to(() => DetailPage(showId: show.id)),
              ),
            );
          },
        );
      }),
    );
  }
}