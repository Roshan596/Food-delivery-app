import 'package:get/state_manager.dart';

class Cartcontroller extends GetxController{
  var cart=<String,int>{}.obs;
  var total=0.obs;
  void addItem(String name,int price){
    if(cart.containsKey(name)){
      cart[name]=cart[name]!+1;
    }
    else{
      cart[name]=1;
    }
    total.value+=price;
  }
  void removeItem(String name,int price){
    if(cart.containsKey(name)){
      if(cart[name]!>0){
        cart[name]=cart[name]!-1;
        total.value-=price;
      }
    }
  }

  void clearCart() {
    cart.clear();
    total.value=0;
  }
}