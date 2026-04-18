import 'package:app/Controllers/cartController.dart';
import 'package:app/Controllers/productController.dart';
import 'package:app/Screens/cartScreen.dart';
import 'package:app/Widgets/foodlist.dart';
import 'package:app/Widgets/mainfood.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Homescreen extends StatelessWidget {
   Homescreen({super.key});
   final Cartcontroller cartController = Get.put(Cartcontroller());
   final Productcontroller productcontroller=Get.put(Productcontroller());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100], // 🔥 premium feel
      appBar: AppBar(
        backgroundColor: Colors.grey[200],
        elevation: 0,
        title: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Row(
            children: [
              const Icon(Icons.location_on, color: Colors.red),
              const SizedBox(width: 5),
              const Text(
                "Mumbai",
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Spacer(),
              Container(
                height: 40,
                width: 40,
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: const Icon(
                  Icons.account_circle_outlined,
                  color: Colors.white,
                ),
              )
            ],
          ),
        ),
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            /// 🔍 SEARCH BAR
            Padding(
              padding: const EdgeInsets.all(20),
              child: Container(
                height: 50,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.2),
                      blurRadius: 6,
                      offset: const Offset(0, 3),
                    )
                  ],
                ),
                child:  TextFormField(
                  onChanged: (value) {
                    productcontroller.fetchMeals(value);
                   
                  },
                  
                  decoration: InputDecoration(
                    hintText: "Search for food...",
                    prefixIcon: Icon(Icons.search),
                    border: InputBorder.none,
                  ),
                ),
              ),
            ),

            /// 🍔 CATEGORY TITLE
             Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  Text(
                    "Categories",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Spacer(),
                  Padding(
                    padding: EdgeInsets.only(right: 20),
                    child: Stack(
  children: [
    InkWell(
      onTap: () {
        Get.to(()=>Cartscreen());
      },
      
      child: Icon(Icons.shopping_bag)),

    Positioned(
      right: -2,
      top: -2,
      child: Obx(() => cartController.cart.isEmpty
          ? SizedBox()
          : Container(
              padding: EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: Colors.red,
                shape: BoxShape.circle,
              ),
              child: Text(
                cartController.cart.length.toString(),
                style: TextStyle(color: Colors.white, fontSize: 10),
              ),
            )),
    )
  ],
)
                  ),
                ],
              ),
            ),

            const SizedBox(height: 10),

            /// 🧱 HORIZONTAL CATEGORY LIST
            SizedBox(
              height: 120,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.only(left: 20),
                children: const [
                  Foodlist(image: "images/pizza.jpg", title: "Pizza"),
                  SizedBox(width: 15),
                  Foodlist(image: "images/burger.jpg", title: "Burger"),
                  SizedBox(width: 15),
                  Foodlist(image: "images/sandwich.jpg", title: "Sandwich"),
                  SizedBox(width: 15),
                  Foodlist(image: "images/pasta.jpg", title: "Pasta"),
                  SizedBox(width: 15,),
                  Foodlist(image: "images/dosa.jpg", title: "Dosa"),
                ],
              ),
            ),

            const SizedBox(height: 20),

            
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                "Popular",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 10),

          
          Obx(() {
  if (productcontroller.isLoading.value) {
    return Center(child: CircularProgressIndicator());
  }
  Obx((){
  if(productcontroller.meals.isEmpty){
    return Center(child: Text("No meals found"));
    
    
  }
  if(productcontroller.meals.isEmpty){  
    return Center(child: Text("No meals found"),);
  
  }
  if(productcontroller.meals.contains(null)){
    return Center(child: Text("No meals found"),);
  }
  return SizedBox();

  }
  

  );

  return ListView.builder(
    shrinkWrap: true,
    physics: NeverScrollableScrollPhysics(),
    itemCount: productcontroller.meals.length,
    itemBuilder: (context, index) {
      var product = productcontroller.meals[index];

      return Mainfood(
        image: product.image,
        title: product.name,
        price: (10+index),
        meal: product,
      );
    },
  );
}),
            const SizedBox(height: 20),
            Obx(()=>Text(
              "Total: \$${cartController.total.value}",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            )),
          ],
        ),
      ),
    );
  }
}