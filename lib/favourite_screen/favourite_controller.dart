import 'package:get/get.dart';
import 'package:one_month_project/expoler_screen/expler_model.dart';

class FavoriteController extends GetxController {
  RxList<ExplerModels> favoriteItems = <ExplerModels>[].obs;

  void toggleFavorite(ExplerModels product) {
    if (favoriteItems.contains(product)) {
      favoriteItems.remove(product);
    }
    else {
      favoriteItems.add(product);
    }
    update();
  }

  bool isFavorite(ExplerModels product) {
    return favoriteItems.contains(product);
  }
}
