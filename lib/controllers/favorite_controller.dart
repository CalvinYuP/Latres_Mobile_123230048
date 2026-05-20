import 'package:get/get.dart';
import 'package:hive/hive.dart';
import '../models/show_model.dart';

class FavoriteController extends GetxController {
  final Box _box = Hive.box('favoritesBox');
  var favoritesList = <ShowModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadFavorites();
  }

  void loadFavorites() {
    
    final data = _box.values.map((e) => ShowModel.fromJson(Map<String, dynamic>.from(e))).toList();
    favoritesList.assignAll(data);
  }


  bool isFavorite(int id) {
  
    return favoritesList.any((item) => item.id == id);
  }
  // ------------------------------

  void toggleFavorite(ShowModel show) {
 
    if (_box.containsKey(show.id)) {
      _box.delete(show.id);
    } else {
   
      _box.put(show.id, show.toJson());
    }
    loadFavorites(); 
  }

  void removeFavorite(int id) {
    _box.delete(id);
    loadFavorites();
  }
}