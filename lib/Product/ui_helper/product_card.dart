import 'package:flutter/material.dart';

class ProductCard extends StatelessWidget {
  final String? image;
  final String? productName;
  final num? productPrice;
  final VoidCallback onTap;

  const ProductCard({
    Key? key,
    required this.image,
    required this.productName,
    required this.productPrice,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                  child: Image.network(image!)),
              Text(productName!,style: TextStyle(fontSize: 16,fontWeight: FontWeight.bold),),
              SizedBox(height: 5,),
              Text(productPrice!.toString(),  style: TextStyle(color: Colors.red),)
            ],
          ),
        ),
      ),
    );
  }
}
