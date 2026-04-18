import 'package:app/model/mealModel.dart';
import 'package:dio/dio.dart';

class Apiservice {
  final Dio dio=Dio();
  Future<List<dynamic>> fetchMeals(String query) async{
    try{
      var respnse=await dio.get("https://www.themealdb.com/api/json/v1/1/search.php?s=",
      queryParameters: {"s":query});
      if(respnse.statusCode==200){
        List data=respnse.data['meals']??[];
        return data.map((e)=>Meal.fromJson(e)).toList();
      }
      return [];
    }
    catch(e){
      print("Error:$e");
      return [];
    }
  }
}