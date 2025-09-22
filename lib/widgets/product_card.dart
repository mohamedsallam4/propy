import 'package:flutter/material.dart';
import 'package:propy/data/model/product_model.dart';

class ProductCard extends StatelessWidget {
  const ProductCard({super.key,
  
  required this.product
  
  });
  final ProductModel product;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(6.0),
      child: Container(
        height: 240,
        width: 160,
        decoration: BoxDecoration(
          color: const Color.fromARGB(246, 246, 248, 255),
          borderRadius: BorderRadius.circular(24),
        ),
        child: Column(
          children: [
            SizedBox(
              height: 120,

              child: Image.network(
                product.thumbnail,
                fit: BoxFit.cover,
              ),
            ),
            Text(
           product.title,
             maxLines: 2,
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700,overflow: TextOverflow.ellipsis,),
            ),
            SizedBox(height: 10),
            Row(
              children: [
                Text(
                  "${product.price}\$",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.green,
                  ),
                ),
                Spacer(),
                Icon(Icons.star, color: Colors.orange),
                Text(
                  "${product.rating}",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
