import 'package:app/Controllers/cartController.dart';
import 'package:app/Widgets/favourite.dart';
import 'package:app/model/mealModel.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Mainfood extends StatefulWidget {
  const Mainfood({
    super.key,
    required this.image,
    required this.title,
    required this.price,
    required this.meal,
  });

  final String image;
  final String title;
  final int price;
  final Meal meal;

  @override
  State<Mainfood> createState() => _MainfoodState();
}

class _MainfoodState extends State<Mainfood> {
  final cartcontroller = Get.find<Cartcontroller>();
 

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Row(
            children: [

              
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.network(
                  widget.image,
                  height: 100,
                  width: 100,
                  fit: BoxFit.cover,
                ),
              ),

              const SizedBox(width: 15),

              /// 🧾 DETAILS
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 8),

                    Text(
                      "₹${widget.price}",
                      style: const TextStyle(
                        color: Colors.red,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 10,),
               Favourite(meal: widget.meal),
  
                const SizedBox(width: 10),  

               
              Column(
                children: [

                  /// ADD
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.green,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: IconButton(
                      onPressed: () {
                        cartcontroller.addItem(widget.title, widget.price);
                      },
                      icon: const Icon(Icons.add, color: Colors.white),
                    ),
                  ),

                  const SizedBox(height: 8),

                  
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: IconButton(
                      onPressed: () {
                        if (!cartcontroller.cart.containsKey(widget.title)) {
                          Get.snackbar(
                            "Nothing to remove",
                            "Please add ${widget.title} first",
                            backgroundColor: Colors.orange,
                            colorText: Colors.white,
                            snackPosition: SnackPosition.BOTTOM,
                          );
                          return;
                        }

                        cartcontroller.removeItem(widget.title, widget.price);

                        Get.snackbar(
                          "Removed",
                          "${widget.title} removed",
                          backgroundColor: Colors.red,
                          colorText: Colors.white,
                          snackPosition: SnackPosition.BOTTOM,
                        );
                      },
                      icon: const Icon(Icons.remove, color: Colors.white),
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}