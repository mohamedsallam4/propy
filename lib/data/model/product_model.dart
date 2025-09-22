class ProductModel {
  final int id;

  final String title;
  final double price;
  final List<dynamic> tags;
  final String thumbnail;
  final double rating;

  ProductModel({
    required this.id,
    required this.title,
    required this.price,
    required this.tags,
    required this.thumbnail,
    required this.rating,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    //هنا عملنا فنكسن علشان تاخد ال جيسون ودحوله لؤبجيكتس
    //عملنا داله اسمها فروم جيسون ايا كان اسمها اي وبتباصيلها ريسبونس ال راجعلك من السرفر ال هوا جيسون هتسميه بردو اي اسم عادي 
    //هنا بقولو نظملي الداتا ال راجعه على الشكل ال انا عامله فوق في كلاس برودكت مودل
    //وطبعا بعديها هتبدأ تعرفه ينظم المودل ال راجعله من الجيسون ال راجعله
  // وهتسمي دارت اوبجيكت تندهله بيها بعد كدا
    return ProductModel(
      id: json["id"],
      title: json["title"],
      price: json["price"],
      tags: json["tags"],
      thumbnail: json["thumbnail"],
      rating: json["rating"],
    );
  }
}
