import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/show_controller.dart';
import '../core_utils.dart';
import 'detail_page.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});
  final ShowController controller = Get.put(ShowController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Skuy Nonton!')),
      body: Obx(() {
        if (controller.isLoading.value) return const Center(child: CircularProgressIndicator(color: AppColors.primary));
        return GridView.builder(
          padding: const EdgeInsets.all(10),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, crossAxisSpacing: 10, mainAxisSpacing: 10, childAspectRatio: 0.65,
          ),
          itemCount: controller.showList.length,
          itemBuilder: (context, index) {
            final show = controller.showList[index];
            return GestureDetector(
              onTap: () => Get.to(() => DetailPage(showId: show.id)),
              child: Card(
                color: AppColors.cardColor,
                clipBehavior: Clip.antiAlias,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(
                      child: show.imageUrl.isNotEmpty 
                          ? Image.network(show.imageUrl, fit: BoxFit.cover)
                          : const Icon(Icons.movie, size: 50, color: AppColors.textGrey),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(show.name, style: AppTextStyles.subHeading, maxLines: 1, overflow: TextOverflow.ellipsis),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              const Icon(Icons.star, color: Colors.amber, size: 16),
                              const SizedBox(width: 4),
                              Text(show.rating.toString(), style: const TextStyle(color: Colors.amber, fontWeight: FontWeight.bold)),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      }),
    );
  }
}