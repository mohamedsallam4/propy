import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:propy/data/model/product_model.dart';
import 'package:propy/data/repositorys/product_repository.dart';
import 'package:propy/networking/api_error_model.dart';
part 'products_state.dart';

//حاجات مبدئيه لازم تكون عارفها
//الداتا بتيجي لاول مره للتطبيق عن طريق كلاس الويب سيرفس
//وبعد كدا بتبدأ تعمل اوبجيكت من الويب سيرفيس بداخل الريبو علشان تستقبل الريسبونس ال راجعلك
//وبعد كدا تاخد الريسبونس تعمل عليه لوب وتحوله ل برودكت مودل
//وبعد كدا تستقبل الريبو في الكيوبت علشان يبدأ يهندل الداتا ويباصيها ل اليو اي

class ProductsCubit extends Cubit<ProductsState> {
  ProductsCubit({required this.productRepository}) : super(ProductsInitial());
  //هنا بتقوله بدايتك هيا الانيشيال استيت وبتباصيها في الكونستراكتور بتاع الكيوبت 

  final ProductRepository productRepository;
  // اخد ت اوبجيكت من الريبو علشان اوصل للريسبونس

  getProductsResponse() async {
    //في البداية الكول بيكون الاستيت ايز لودينج
    emit(ProductsLoading());
    final /*ApiResult <List<ProductModel>>*/ result = await productRepository.getProduct();
    result.when(onSuccess: (data) {

      return emit(ProductsLoaded(products: data));


    },
     onError: (e) {


    return  emit(ProductsError(errorModel: e));
 
    });
    //هنا بقوله يبرنس دلوقتي هتخزنلي الريسبونس ال راجع من الداله ال هيا في الريبو في متغير من نوع ليست اوف برودكت مودل انا عملته علشان استقبل في البيانات الاخيره علشان ابدأ اظبطها مع ال يو اي

    //هنا بتقولو لو البرودكتس رجعت ف استدعيلي ال برودكت لودد
  }
}



//خلينا نقول الفلوو بتاعنا هيكون 
//الداتا بتيجي من السرفر على شكل جيسون وبيتحكم فيها الدايو في فايل الويب سيرفيس 
// طيب نفترض ان عندنا في غلط في استقبال البيانات من السرفر فهيكون عندنا فايل كامل علشان الاخطاء ال ممكن تحصل بحيث يكون سهل اداره البرنامج وتقدر تحدد مشاكلك بسهوله 
//