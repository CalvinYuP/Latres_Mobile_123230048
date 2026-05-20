import 'package:get/get.dart';
import '../services/api_service.dart';
import '../models/show_model.dart';

class ShowController extends GetxController {
  var isLoading = true.obs;
  var showList = <ShowModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchData();
  }

  void fetchData() async {
    try {
      isLoading(true);
      var shows = await ApiService.fetchShows();
      showList.assignAll(shows);
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      isLoading(false);
    }
  }
}