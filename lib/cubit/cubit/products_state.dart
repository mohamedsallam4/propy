part of 'products_cubit.dart';

@immutable
sealed class ProductsState {}

final class ProductsInitial extends ProductsState {}
//دا في بداية التطبيق خالص في الاول اول ما المستخدم بيفتح التطبيق

final class ProductsLoading extends ProductsState {}
//دا في حالة ان ال ديو او الاتش تي تي بي  ريكويست بتكول لل الايبياي

final class ProductsLoaded extends ProductsState {
  final List<ProductModel> products;

  ProductsLoaded({required this.products});
}
//دا في حالة ان فعلا قدر يوصل للبيانات ال في السرفر وبعد ذلك يبتدي ياخد الريسبونس بتاعي يخزنه في ال برودكتس  على هيئة برودكت موديل

final class ProductsError extends ProductsState {

  final ApiErrorModel errorModel;
  ProductsError( {required this.errorModel});
}
//دا في حالة ان في خطأ في اتصال بالسرفر او في مشكله ما عندك بيرجعلك  الخطا في المتغير ال اسمو ماسج 
