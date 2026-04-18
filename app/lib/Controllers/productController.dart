import 'package:app/model/mealModel.dart';
import 'package:app/services/apiService.dart';
import 'package:get/state_manager.dart';

class Productcontroller extends GetxController {
  var meals = <Meal>[].obs;
  var isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchMeals("");
  }

  void fetchMeals(String query) async {
    try {
      isLoading.value = true;
      meals.value=(await Apiservice().fetchMeals(query) as List<Meal>);
    } catch (e) {
      print("Error: $e");
    } finally {
      isLoading.value = false;
    }
  }
  var favourites = <Meal>[].obs;

void toggleFavourite(Meal meal) {
  if (favourites.contains(meal)) {
    favourites.remove(meal);
  } else {
    favourites.add(meal);
  }
}

bool isFavourite(Meal meal) {
  return favourites.contains(meal);
}
}