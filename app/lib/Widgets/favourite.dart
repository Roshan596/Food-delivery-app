import 'package:app/Controllers/productController.dart';
import 'package:app/model/mealModel.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Favourite extends StatefulWidget {
  final Meal meal;

  const Favourite({super.key, required this.meal});

  @override
  State<Favourite> createState() => _FavouriteState();
}

class _FavouriteState extends State<Favourite> {
  @override
  Widget build(BuildContext context) {
    final productController = Get.find<Productcontroller>();

    return IconButton(
      onPressed: () {
        productController.toggleFavourite(widget.meal);
      },
      icon: Obx(() {
        return Icon(
          productController.isFavourite(widget.meal)
              ? Icons.favorite
              : Icons.favorite_border,
          color: productController.isFavourite(widget.meal)
              ? Colors.red
              : Colors.grey,
        );
      }),
    );
  }
}