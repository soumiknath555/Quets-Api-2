import 'package:flutter/material.dart';
import 'package:quets_api_2/Product/models/product_models.dart';

class DetailsPage extends StatelessWidget {

  final ProductModels selectedProduct;

  DetailsPage({required this.selectedProduct});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(selectedProduct.title!),),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Container(
            width: double.infinity,
            child: Column(
              children: [
                Image.network(selectedProduct.images![0]),
          
                Text(selectedProduct.title!),
          
                Text(selectedProduct.price!.toString()),
          
                Text(selectedProduct.description!),
                Text(selectedProduct.category!),
                Text(selectedProduct.rating!.toString()),
              ],
            ),
          ),
        ),
      ),

    );
  }
}
