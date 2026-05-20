import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../services/api_service.dart';
import '../controllers/favorite_controller.dart';
import '../models/show_model.dart';
import '../core_utils.dart';

class DetailPage extends StatelessWidget {
  final int showId;
  DetailPage({super.key, required this.showId});
  final FavoriteController favController = Get.put(FavoriteController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder<ShowModel>(
        future: ApiService.fetchShowDetails(showId),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) return const Center(child: CircularProgressIndicator(color: AppColors.primary));
          if (snapshot.hasError) return Center(child: Text('Error loading data: ${snapshot.error}', style: const TextStyle(color: Colors.white)));
          if (!snapshot.hasData) return const Center(child: Text('No data found.', style: TextStyle(color: Colors.white)));
          
          final show = snapshot.data!;
          final displayImage = show.originalImageUrl.isNotEmpty ? show.originalImageUrl : show.imageUrl;
          final genres = show.genres.join(', ');
          final summaryClean = stripHtmlIfNeeded(show.summary);

          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Stack(
                  children: [
                    displayImage.isNotEmpty 
                        ? Image.network(displayImage, height: 400, width: double.infinity, fit: BoxFit.cover)
                        : Container(height: 400, color: AppColors.cardColor, child: const Center(child: Icon(Icons.movie, size: 100, color: Colors.grey))),
                    SafeArea(
                      child: IconButton(
                        icon: const Icon(Icons.arrow_back, color: Colors.white, size: 30),
                        onPressed: () => Get.back(),
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(child: Text(show.name.toUpperCase(), style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white))),
                          Obx(() => IconButton(
                            icon: Icon(favController.isFavorite(show.id) ? Icons.favorite : Icons.favorite_border, color: AppColors.primary, size: 30),
                            onPressed: () => favController.toggleFavorite(show),
                          )),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          const Icon(Icons.star, color: Colors.amber, size: 20),
                          const SizedBox(width: 4),
                          Text(show.rating.toString(), style: const TextStyle(color: Colors.amber, fontSize: 18, fontWeight: FontWeight.bold)),
                          const SizedBox(width: 16),
                          Expanded(child: Text(genres, style: const TextStyle(color: AppColors.textGrey, fontSize: 16))),
                        ],
                      ),
                      const SizedBox(height: 20),
                      SizedBox(
                        width: double.infinity, height: 45,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
                          onPressed: () {}, child: const Text('Nonton', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                        ),
                      ),
                      const SizedBox(height: 20),
                      const Text('Overview', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 10),
                      Text(summaryClean, style: const TextStyle(color: Colors.grey, fontSize: 15, height: 1.5)),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}