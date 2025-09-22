import 'package:dio/dio.dart';
import 'package:propy/constants/api_constants.dart';

class ProductWebServies {
  //انا هنا هستخدم دايو 
  //ف عملت اوبجيكت من الكلاس او الباكدج الخارجي ال مستخدمه ال اسمه دايو 
  final Dio dio;

  ProductWebServies({required this.dio});
  Future<Response> getProductResponse() {
    //فنكشن بقدر فيها اتواصل مباشر مع السرفر وبترجعلي الريسبونس
  return dio.get("${ApiConstants.basseUrl}${ApiConstants.products}");
  //هنا بتقوله بقا عن طريق الفنكشن ال اسمها جيت ال بتاخد اللينك  ال هتجيب منه البيانات من السرفر 
  // عندي هنا انا مخزن البيز يو ار ال لوحده في متغير ومخزن الهيدرز في متغير تاني واستقبلتهم في فنكشن جيت 
  

 
  }
}
